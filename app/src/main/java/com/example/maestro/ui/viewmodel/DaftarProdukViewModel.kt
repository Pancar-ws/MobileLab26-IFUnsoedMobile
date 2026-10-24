package com.example.maestro.ui.viewmodel

import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import com.example.maestro.data.dummy.DummyData
import com.example.maestro.data.model.Product
import com.example.maestro.network.RetrofitInstance
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow
import kotlinx.coroutines.flow.update
import kotlinx.coroutines.launch

class DaftarProdukViewModel : ViewModel() {
    data class UiState(
        val isLoading: Boolean = false,
        val products: List<Product> = emptyList(),
        val selectedCategoryId: Int? = null,
        val searchQuery: String = ""
    )

    private val _uiState = MutableStateFlow(UiState())
    val uiState: StateFlow<UiState> = _uiState.asStateFlow()

    init {
        // Initialize selected category with first available
        val firstId = DummyData.categories.firstOrNull()?.id
        _uiState.update { it.copy(selectedCategoryId = firstId) }
        refreshProducts()
    }

    fun setCategoryId(categoryId: Int?) {
        _uiState.update { it.copy(selectedCategoryId = categoryId) }
        refreshProducts()
    }

    fun setSearchQuery(query: String) {
        _uiState.update { it.copy(searchQuery = query) }
        refreshProducts()
    }

    private fun refreshProducts() {
        viewModelScope.launch {
            _uiState.update { it.copy(isLoading = true) }
            val remoteProducts = try {
                RetrofitInstance.apiService.getProducts()
            } catch (e: Exception) {
                // Fallback to dummy data on network error
                DummyData.products
            }
            val filtered = remoteProducts.filter { product ->
                (uiState.value.selectedCategoryId == null || product.category_id == uiState.value.selectedCategoryId) &&
                (uiState.value.searchQuery.isBlank() || product.name.contains(uiState.value.searchQuery, ignoreCase = true))
            }
            _uiState.update { it.copy(isLoading = false, products = filtered) }
        }
    }
}
