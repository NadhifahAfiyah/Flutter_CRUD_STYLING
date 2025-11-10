### Nama  : Nadhifah Afiyah Qurota'ain
### NIM   : 362458302100
### Kelas : 2D TRPL

# CRUD dan STYLING

## Tujuan Praktikum
    Tujuan dari praktikum ini adalah agar mahasiswa mampu memahami konsep dasar API serta mengimplementasikan operasi CRUD(Create, Read, Update, Delete) menggunakan Flutter dan Package http dengan memanfaatkan API Eksternal.
    selain itu, mahasiswa diharapkan mampu menampilkan data dari API ke dalam UI Flutter secara dinamis, menerapkan validasi input, serta melakukan penataan tampilan(Styling) agar aplikasi lebih interatif dan responsif


## Dasar Teori
1. **Aplication programming Interface (API)** 
    adalah perantara yang memungkinkan aplikasi berkomunikasi satu sama lain. Dalam konteks ini, aplikasi flutter bertindak sebagai client yang mengirimkan permintaan dan menerima respons dari server melalui API eksternal

2. **Rest API**
     atau REST (Representational State Transfer) adalah arsitektur yang menggunakan protokol HTTP untuk melakukan operasi terhadap resource. metode HTTP yang digunakan yaitu 
    1. GET (mengambil data dari server/Read)
    2. POST (menambahkan data baru/create)
    3. PUT (memperbarui data yang ada/Update)
    4. DELETE (menghapus data)

3. **JSON (JAvaScript Object Notation)**
    digunakan untuk pertukaran data antar sistem. formatnya sederhana dan mudah dipahami oleh manusia maupun mesin.

4. **Package HTTP**
    Package HTTP digunakan untuk melakukan request HTTP di flutter. berikut beberapa fungsi penting yaitu
    1. http.get() untuk mengambil data (GET)
    2. http.post() untuk menambah data (POST)
    3. http.put() untuk memperbarui data (PUT)
    4. http.delete() untuk menghapus data (DELETE)


## Langkah-Langkah Implementasi
1. **Setup Proyek**
    - membuat proyek flutter baru dengan nama praktikum_api_crud
    - menambahkan dependensi pada pubspec.yaml
2. **Membuat Model Data** yaitu membuat file dengan nama user_model.dart dan model yang digunakan untuk memetakan struktur JSON ke objek dart
3. **Membuat Service API** yaitu membuat file dengan nama api_service.dart dan kela sini mengatur komunikasi antara flutter dan API eksternal.
4. **Membuat Tampilan Utama** yaitu menampilkan daftar pengguna, serta menyediakan tombol tambah, edit, dan hapus
   1. menambahkan FutureBuilder untuk menampilkan data
   2. menambahkan fungsi _refreshUserList() untuk memperbarui daftar
   3. menambahkan FloatingActionButton untuk menuju halaman tambah user
5. **Menambahkan Data** dengan membuat file baru dengan nama add_user_page.dart. halaman form untuk menambah user baru
   1. menggunakan TextFormField dengan validasi
   2. mengirim data ke server menggunakan POST
6. **Mengubah Data** dengan membuat file edit_user_page.dart yaitu halaman edit user. 
   1. mengambil data awal user
   2. mengirim perubahan menggunakan PUT
7. **Menghapus Data** menggunakan dialod konfirmasi (AlertDialog) dan menghapus data menggunakan delete.


## Analisis Kode
1. main.dart untuk mengatur UI utama dan navigasi antar halaman
2. api_service.dart untuk mengatur semua request API (GET, POST, PUT, DELETE)
3. user_model.dart untuk model data user, memetakan JSON dari API
4. add_user_page.dart untuk form tambah data pengguna baru
5. edit_user_page.dart untuk form edit data pengguna yang sudah ada

## Hasil Implementasi
**Tampilan Aplikasi**
1. Halaman Utama menampilkan daftar pengguna dari API
    ![alt text](<dokumentasi/halaman utama.jpg>)
2. Tombol Add(+) membuka form tambah user
    ![alt text](<dokumentasi/tombol +.jpg>)
   - Tampilan tambah user
    ![alt text](<dokumentasi/tambah user.jpg>)
3. Tombol Edit mengarahkan ke halaman edit user
    ![alt text](<dokumentasi/perbarui data.jpg>)
   - Tampilan Update User
    ![alt text](<dokumentasi/update user.jpg>)
4. tombol Delete menampilkan dialog konfirmasi
    ![alt text](<dokumentasi/hapus data.jpg>)
    - tampilan konfirmasi hapus
    ![alt text](<dokumentasi/konfirmasi hapus.jpg>)

## Kesimpulan
    Daru praktikum ini dapat disimpulkan bahwa flutter bisa digunakan untuk menghubungkan aplikasi dengan API menggunakan package http. Operasi CRUD dapat dijalankan dengan mudah, data dari API dapat ditampilkan ke dalam aplikasi, dan penggunaan FutureBuilder serta setState membantu dalam mengelola data secara asincron.