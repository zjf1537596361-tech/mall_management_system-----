package com.leonyin.controller.admin;

import com.leonyin.dao.ProductDao;
import com.leonyin.dao.impl.ProductDaoImpl;
import com.leonyin.entity.Product;
import com.leonyin.util.JsonUtil;
import com.leonyin.util.timeUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;
import java.io.File;
import java.io.IOException;
import java.util.HashMap;
import java.util.Map;
import java.util.UUID;

@WebServlet("/admin/upload")
@MultipartConfig(
        maxFileSize = 1024 * 1024 * 5,  // 最大5MB
        maxRequestSize = 1024 * 1024 * 10  // 最大10MB
)
public class ImageUploadServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private final ProductDao productDao = new ProductDaoImpl();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json;charset=UTF-8");

        Map<String, Object> result = new HashMap<>();

        try {
            String productId = request.getParameter("productId");
            if (productId == null || productId.trim().isEmpty()) {
                result.put("success", false);
                result.put("message", "商品ID不能为空");
                JsonUtil.writeJson(response, result);
                return;
            }

            Part filePart = request.getPart("productImage");
            if (filePart == null || filePart.getSize() == 0) {
                result.put("success", false);
                result.put("message", "请选择要上传的图片");
                JsonUtil.writeJson(response, result);
                return;
            }

            String fileName = filePart.getSubmittedFileName();
            String fileExt = fileName.substring(fileName.lastIndexOf("."));

            if (!fileExt.equalsIgnoreCase(".jpg") && !fileExt.equalsIgnoreCase(".jpeg")
                    && !fileExt.equalsIgnoreCase(".png") && !fileExt.equalsIgnoreCase(".gif")) {
                result.put("success", false);
                result.put("message", "只支持JPG、PNG、GIF格式的图片");
                JsonUtil.writeJson(response, result);
                return;
            }

            String saveFileName = UUID.randomUUID().toString() + fileExt;
            String uploadPath = getServletContext().getRealPath("") + File.separator + "images" + File.separator + "products";

            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) {
                uploadDir.mkdirs();
            }

            filePart.write(uploadPath + File.separator + saveFileName);

            String imageUrl = "/images/products/" + saveFileName;

            Product product = productDao.findById(productId);
            if (product != null) {
                product.setImageUrl(imageUrl);
                product.setUpdateTime(timeUtil.getCurrentTimeInMillis());
                productDao.update(product);

                result.put("success", true);
                result.put("message", "图片上传成功");
                result.put("imageUrl", imageUrl);
            } else {
                result.put("success", false);
                result.put("message", "商品不存在");
            }

        } catch (Exception e) {
            e.printStackTrace();
            result.put("success", false);
            result.put("message", "上传失败: " + e.getMessage());
        }

        JsonUtil.writeJson(response, result);
    }
}
