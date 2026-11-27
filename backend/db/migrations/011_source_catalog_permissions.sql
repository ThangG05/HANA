-- Manager can maintain lead sources while preserving historical references.
BEGIN;
INSERT INTO public.quyen_vai_tro(vai_tro_id, doi_tuong, hanh_dong, pham_vi)
SELECT v.vai_tro_id, 'nguon_khach', p.hanh_dong, 'toan_bo'
FROM public.vai_tro v CROSS JOIN (VALUES ('xem'), ('them'), ('sua')) AS p(hanh_dong)
WHERE v.ma_vai_tro = 'quan_ly'
ON CONFLICT DO NOTHING;
COMMIT;
