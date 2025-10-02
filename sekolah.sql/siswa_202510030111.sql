INSERT INTO public.siswa (nama,umur,jurusan) VALUES
	 ('Andi Saputra',16,'IPA'),
	 ('Budi Hartono',17,'IPS'),
	 ('Citra Lestari',16,'IPA'),
	 ('Dewi Anggraini',17,'Bahasa'),
	 ('Eko Prasetyo',16,'IPS');


CREATE TABLE public.siswa (
	id serial4 NOT NULL,
	nama varchar(100) NOT NULL,
	umur int4 NULL,
	jurusan varchar(50) NULL,
	CONSTRAINT siswa_pkey PRIMARY KEY (id)
);

SET jurusan = 'IPA'
WHERE nama = 'Eko Prasetyo';

 ('Andi Saputra',16,'IPA'),
	 ('Budi Hartono',17,'IPS'),
	 ('Citra Lestari',16,'IPA'),
	 ('Dewi Anggraini',17,'Bahasa'),
	 ('Eko Prasetyo',16,'IPA');

SELECT
    s.nama,
    s.jurusan,
    AVG(n.nilai) AS rata_rata_nilai
FROM siswa s
JOIN nilai n ON s.id = n.siswa_id
GROUP BY s.id, s.nama, s.jurusan
ORDER BY rata_rata_nilai DESC;
