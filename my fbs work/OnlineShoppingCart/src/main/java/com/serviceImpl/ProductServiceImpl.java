package com.serviceImpl;

import com.dao.ProductDAO;
import java.util.List;

import com.DAOImpl.ProductDAOImpl;
import com.bean.Product;
import com.service.ProductService;

public class ProductServiceImpl implements ProductService {

    ProductDAO dao = new ProductDAOImpl();

    public boolean addProduct(Product p) {
        // BUG FIX: old code blocked price<=0 or quantity<=0 silently
        // Now only check name is not null
        if (p.getName() == null || p.getName().trim().isEmpty()) {
            System.out.println("ProductService: name is empty — blocked");
            return false;
        }
        System.out.println("ProductService: calling dao.addProduct for " + p.getName());
        return dao.addProduct(p);
    }

    public boolean updateProduct(Product p) {
        if (p.getId() <= 0) {
            return false;
        }
        return dao.updateProduct(p);
    }

    public boolean deleteProduct(int id) {
        if (id <= 0) {
            return false;
        }
        return dao.deleteProduct(id);
    }

    @Override
    public List<Product> getAllProducts() {
        return dao.getAllProducts();
    }
}
