% kullanıcıdan değer alıp x_degeri ne ata
x_degeri = input('Lütfen hesaplanacak x değerini giriniz: ');

% taylor serisindeki terim sayısını alıp terim_sayisi na ata
terim_sayisi = input('Lütfen kullanılacak terim sayısını (n) giriniz: ');

% taylor serisi yaklaşımı sonucunu tutacak olan değişkeni 0 olarak başlat
taylor_yaklasimi = 0;

% Taylor serisi formülüne göre 0'dan terim sayısı - 1 e kadar dönecek for döngüsünü başlatıyoruz
for k = 0:(terim_sayisi - 1)
    % Taylor serisinin k. terimini (x^k / k!) hesaplayıp toplama ekliyoruz
    taylor_yaklasimi = taylor_yaklasimi + (x_degeri^k) / factorial(k);
% Döngüyü sonlandır
end

% gerçek e^x değerini hesapla
gercek_deger = exp(x_degeri);

% Hesaplanan Taylor yaklaşımı sonucunu komut penceresine yazdırıyoruz
fprintf('Taylor Serisi ile Hesaplanan Yaklaşık Değer: %.6f\n', taylor_yaklasimi);

% exp() fonksiyonu ile bulunan gerçek değeri komut penceresine yazdırıyoruz
fprintf('MATLAB exp() Fonksiyonu ile Gerçek Değer: %.6f\n', gercek_deger);

% Grafik çizimi için x ekseni değerleri oluşturuyoruz (girilen x değerini kapsayacak bir aralık seçiyoruz)
grafik_x_ekseni = linspace(-abs(x_degeri)-2, abs(x_degeri)+2, 100);

% Gerçek e^x eğrisinin y değerlerini grafiğe özel hesaplıyoruz
gercek_y_ekseni = exp(grafik_x_ekseni);

% Taylor serisi yaklaşımının y değerlerini tutmak için sıfırlardan oluşan bir dizi oluşturuyoruz
taylor_y_ekseni = zeros(size(grafik_x_ekseni));

% Grafik üzerindeki her bir x noktası için ayrı ayrı Taylor serisi hesabı yapmak üzere döngü
for i = 1:length(grafik_x_ekseni)
    % İlgili indisteki güncel x değerini alıyoruz
    guncel_x = grafik_x_ekseni(i);
    % O anki x değeri için Taylor toplamını sıfırdan başlatıyoruz
    guncel_toplam = 0;
    % Belirtilen terim sayısına kadar dönecek iç döngü
    for k = 0:(terim_sayisi - 1)
        % Güncel x değeri için Taylor serisinin k. terimini hesaplayıp toplama ekleme
        guncel_toplam = guncel_toplam + (guncel_x^k) / factorial(k);
    % İç döngünün sonlandığını belirtiyoruz
    end
    % Elde edilen toplam değeri, taylor grafiği y ekseni dizisine kaydediyoruz
    taylor_y_ekseni(i) = guncel_toplam;
% Dış döngünün sonlandığını belirtiyoruz
end

% Çizim için
figure;

% Gerçek e^x eğrisini mavi renk b ve düz çizgi ile çizdiriyoruz
plot(grafik_x_ekseni, gercek_y_ekseni, 'b-', 'LineWidth', 2);

% İkinci çizimi de aynı grafik penceresine ekleyebilmek için hold on komutunu kullanıyoruz
hold on;

% Taylor serisi yaklaşım eğrisini kırmızı renk r ve kesik çizgi -- ile çizdiriyoruz
plot(grafik_x_ekseni, taylor_y_ekseni, 'r--', 'LineWidth', 2);

% arka plana grid ekliyoruz
grid on;

% X eksenini isimlendiriyoruz
xlabel('x değerleri');

% Y eksenini isimlendiriyoruz
ylabel('f(x) değerleri');

% çizgilerin hangi veriye ait olduğunu belirten bir açıklama kutusu ekliyoruz
legend('Gerçek e^x Eğrisi', 'Taylor Serisi Yaklaşımı', 'Location', 'best');

% Çizim işlemini sonlandır
hold off;
