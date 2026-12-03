Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269033;
	b=q0lOuZ0YiXBldor2M/B6Bpy5Efm5XU+Wd4Ef1XRGHMbAV7ldy18dTDFKKRtdYec6wsCr
	 oxkysVcozszhe6eGR1EYThhipx0kjtQFUXRTFC8mPysW5avqPMypSC2No85iloOlgiJTo
	 JagkKSBC+wAsTZ+zhuc+Nn4/JIo6cklrxsC9zws8jz0PFqwfj41Vc6oBX6XfbKw5u7RqN
	 xbI5q0px2a39ZGUVlR1hFaxkcWd6sCL43VITF7us/uIGYCAGcjRLNGXXvKeKAgVI0WFSg
	 d5NiSDE3LqOjIwQ+fKmeHWvmo0o06oApwz4q2Emp5gZCJGKyJFwgIAYzTWsXJZB78rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=+SIcSqKr+wvlPB8omZ9E3xiCbKuZhaNV1LzzqcdqZTo=;
	b=0S3Sr5RiytLTxYY3wrnWST0W5klUaj8WHyadKZ3uEcq+W1MuOWn+gu5eUchzH3fCCmNw
	 gzlpNE42uAhX3X31rrRse8LXT0az/I2TuGiS45O+lBAkkmaWuZfOJypK6BIFp9bufYhuB
	 o1u2b6Ekk+KAUIGpk+Bv4/kHVsY9OxH8YlJ/kn5D+tJxegnhHGfPOqEPSGiC7RojufsMF
	 9JHV11/PD6to7SxUuSVdXKnGA6pU4Nn9Kam6ejVhBOSILA+kfkcM+bnjY2K1Gyb4nXj/a
	 /OxyBzXx63aydB1RLOa3H4YufGrTW9VcNc++DooN1h33f2/1QGjB/DNlKQTh3h4wokg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EEJrYHyC;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6A07606A332
	for <spacemit@lists.linux.dev>; Thu,  3 Dec 2026 03:37:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6A07606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EEJrYHyC
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8d1aec63541so2935768b3a.3
        for <spacemit@lists.linux.dev>; Wed, 02 Dec 2026 19:37:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796269031; x=1796873831; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+SIcSqKr+wvlPB8omZ9E3xiCbKuZhaNV1LzzqcdqZTo=;
        b=EEJrYHyCrdBGzOCengs00Rp79caPXn1M49TR8NALn0GbutZn82PpJiYS5zWNbc04aY
         BuDjaVsMsDJsWu7q8oWMZC0uUGDRKEPE0Kg1OqS/Wx+zW2ys1z6Mq7p/I6qFjENtTsHy
         ff9UkPwoiz9FLL4ylRRRt5nBhhwvjBEJIBow5R8WiLC5YIKUuAd8RVINe8xfkM/r1d5B
         TRZrkPqZqx1/z6MeQv0yttQ+a9qNVmWDVg2SnD1FF1+wNicFmQbFG6drp+R4NGjw5Tmz
         Vk/of/VVjv0Tu3nHkoXYaVQllk8T7yvIbeBu9y+yzhxYf4enKIdmqK9gqIgdftySWJId
         jOmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796269031; x=1796873831;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+SIcSqKr+wvlPB8omZ9E3xiCbKuZhaNV1LzzqcdqZTo=;
        b=mv+FtQjq0abimlIAq/I9mcH+pah+E91tC0hBwXmfj1NRM/Qk7BtwE0mViCxIS5PVHd
         2aUjbRbqHeHPovEZyVwCtmj7ajzRiZJgbDDMWLH5/8yVsTVU79i1yokc2zXHtMpjIQzB
         23BLFUyhv94lKxvfmkJKm5S0C06FjPb6FqsKe8SlGOlTuW1Mya3XD1qSNiMAybl6pOZQ
         BoSng/y3ERDrwxg3bFXgOKHLltL19NXN3ovvJhUMq7uA2vNQdEhAw03qHuxTqWggG0YC
         NBdf6NwsoNX5WeixSHT4IB6Yvv7jhYWUgDnkPnCjkTTujLoGmfivxLj+RXBZPHSMd+d4
         SxVg==
X-Forwarded-Encrypted: i=1; AL+hErF8PhztPRjIa6w9j7u1V0tHMbvJ3fpy5SgXnW2KJC+qs8Mc+oY2Qiip+3ukP9y3acCfxW9o50esrw==@lists.linux.dev
X-Gm-Message-State: APuU4Z+VkTh4UjsO37dOKdFbWcdwkdUCpadWJbaFthvjb7HWS1/Pd/KB
	yrNznR+Bg1viRWa4qS4e9WjfBQBAZTsJG151VopyDiEQgCmvHdIaCPgR
X-Gm-Gg: AZFdTZfq0bY8tc1+ABfsOQn1BXl8O9C8gBTeNvXbcqQkbYSq2T4xu7F5/C6kMfLptDc
	+39QWfSfEpUSP7DVN5CkfHgnLLzUpOY8uPcw7nH2Tkz7lyR8LBaDFGznE0puhtZMOUZisRmSyqL
	+NRgputD0qYebJbCjwDlJEuHLbSWAbY6Ac46kdHFhcCo5Pr9p03r0+WAY3kTKNiHLdddoKenq8O
	iC95nq5MkrTrDw3caD/s06C5re/XK568ZA2JJ2kQgDJWpDUIvKVvNvKTjmKk1eQgOCym6TMUjZE
	qwwRFwU/mxPxdAA7+d2ZFEJrBjLUMkd9FaJ7UP8jsj9v2NrnkiPoVrQWdxMKxCvUGwxh2lvJP12
	acj0jbkGRZ1cNU6OWgQfGSFGlbwt59gvTJOYmBA0XWt0mMd0DyBrEftcLcxZesS6AwExGfOaS5j
	hUpQZc6tr0Q90JKqmsaTVO6MoLbsIZK4Ba275DlrOpQPA2DRyEe0AQaH2nK5MpftS3E2u17AgX+
	HPD9l8xJsHsuQpS8Xa9CF/xP6wew4H6rUSyuRW+v6iypPmAVKY8m1dl/PhAVtlA7Lw9j7OZ4zXR
	DHGdEpQUKaQnAmQ/NZz3Hauac1hA/gbIhHnJstM5ln9Z
X-Received: by 2002:a05:6a21:798c:b0:3eb:4f29:e4b0 with SMTP id adf61e73a8af0-4014c2573demr38704017637.62.1796269031508;
        Wed, 02 Dec 2026 19:37:11 -0800 (PST)
Received: from morise.tail.syca.top ([20.89.104.82])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cfc8829sm23229832a12.8.2026.12.02.19.37.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 19:37:11 -0800 (PST)
From: Zixian Zeng <sycamoremoon376@gmail.com>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Yixun Lan <dlan@kernel.org>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Aurelien Jarno <aurelien@aurel32.net>,
	Vivian Wang <wangruikang@iscas.ac.cn>,
	Michael Opdenacker <michael.opdenacker@rootcommit.com>,
	Junhui Liu <junhui.liu@pigmoral.tech>,
	Chukun Pan <amadeus@jmu.edu.cn>,
	Anand Moon <linux.amoon@gmail.com>,
	Andre Heider <a.heider@gmail.com>,
	Rob Herring <robh@kernel.org>
Cc: Zixian Zeng <sycamoremoon376@gmail.com>,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev
Subject: [PATCH v2 4/4] riscv: dts: spacemit: k1-orangepi-rv2: fix EEPROM page size
Date: Thu,  3 Dec 2026 11:36:22 +0800
Message-ID: <20261203-fix-bpf3-eeprom-v2-4-4e62be7bf32a@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203-fix-bpf3-eeprom-v2-0-4e62be7bf32a@gmail.com>
References: <20261203-fix-bpf3-eeprom-v2-0-4e62be7bf32a@gmail.com>
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796268889; l=893; i=sycamoremoon376@gmail.com; s=20260926; h=from:subject:message-id; bh=tjtjsucEF24NF9fTrOvQJwhIQJHoevWawpgrntMd4zU=; b=trqZDCXcWrRiPxWujBK90yLKAAQ6baJ6HAz7FtW1flEuQhe7dyyHRmt8giA+YJ3ZI2X9X94Gr Nj5GiYjnQ5EDuQVqo38LSvF70OSJH/IFgp82QkOA5LZiaBTS/SjB6Ro
X-Developer-Key: i=sycamoremoon376@gmail.com; a=ed25519; pk=xO+BwE3DuX3uCUVEo06fonjJtjMp0vUdCPuPP450qO4=
Content-Transfer-Encoding: 8bit

The OrangePi RV2 carries a Giantec GT24C02B EEPROM with an 8-byte
write page. The device tree declares pagesize = <16>, which does not
match the datasheet.

Fixes: ac436e6879f5 ("riscv: dts: spacemit: enable onboard eeprom for OrangePi")
Signed-off-by: Zixian Zeng <sycamoremoon376@gmail.com>
---
 arch/riscv/boot/dts/spacemit/k1-orangepi-rv2.dts | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/riscv/boot/dts/spacemit/k1-orangepi-rv2.dts b/arch/riscv/boot/dts/spacemit/k1-orangepi-rv2.dts
index 790234f3550a..8fd95c8f9db2 100644
--- a/arch/riscv/boot/dts/spacemit/k1-orangepi-rv2.dts
+++ b/arch/riscv/boot/dts/spacemit/k1-orangepi-rv2.dts
@@ -185,7 +185,7 @@ &i2c2 {
 	eeprom@50 {
 		compatible = "atmel,24c02";
 		reg = <0x50>;
-		pagesize = <16>;
+		pagesize = <8>;
 		size = <256>;
 		read-only;
 		vcc-supply = <&buck3_1v8>;

-- 
2.56.0

