USE RikkeiClinicDB;

DELIMITER //
CREATE PROCEDURE TinhTienThanhToan(
    IN p_TongChiPhi DECIMAL(12,2),
    IN p_DienBN VARCHAR(10),
    OUT p_SoTienPhaiThu DECIMAL(12,2),
    OUT p_ThongBao VARCHAR(100)
)
BEGIN

    IF p_TongChiPhi < 0 THEN
        SET p_SoTienPhaiThu = 0;
        SET p_ThongBao = 'Loi: Chi phi khong hop le';

    ELSE
        IF p_DienBN = 'BHYT' THEN
            SET p_SoTienPhaiThu = p_TongChiPhi * 0.8;

        ELSEIF p_DienBN = 'VIP' THEN
            SET p_SoTienPhaiThu = p_TongChiPhi * 0.9;

        ELSE
            SET p_SoTienPhaiThu = p_TongChiPhi;
        END IF;

        SET p_ThongBao = 'Da tinh toan xong';
    END IF;

END //

DELIMITER ;
-- bhyt
CALL TinhTienThanhToan(1000000, 'BHYT', @tien, @tb);
SELECT @tien, @tb;
-- vip
CALL TinhTienThanhToan(1000000, 'VIP', @tien, @tb);
SELECT @tien, @tb;
-- thuong
CALL TinhTienThanhToan(1000000, 'THUONG', @tien, @tb);
SELECT @tien, @tb;
-- loi
CALL TinhTienThanhToan(-500000, 'VIP', @tien, @tb);
SELECT @tien, @tb;