
package dao;

import java.util.List;
import entity.Category;

public interface CategoryDAO {

    // Insert category
    void saveCategory(Category category);

    // Get category using ID
    Category getCategoryById(int id);

    // Get all categories
    List<Category> getAllCategories();

    // Update category
    void updateCategory(Category category);

    // Delete category
    void deleteCategory(int id);
}
