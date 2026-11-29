Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795963431;
	b=s7YZFrx/eBDb37EwhM1s+gj5DCSncrJVQGzP1H03jUwR9V3bloeVhDUjdv9bgsgOYe2Q
	 Dld6EvGY4p2L4OaD+rQ1NZjOlwfff356FW6cSNcfOb1MVjCLNVhycCwCes/fKLEA9zN4V
	 LkhoqmJ2CkxpUoJxgeBbOoctWuWWNfqg9d33QFyKeRonmbfdQaZCh0LpssKeVc/Zvy7AR
	 E7tOqouSRrHDNVm5eon5I9S6MdedtAcEkPq+gBS3gDr3EOZb7RZsAtsKNAI28E8Ywcv3s
	 xNeUAEXHbZZrc6D5ibwooMXyBqNIBQ/+MsOMR6GYJY3388iZ/Cv+ehmQ0unDM3jM8vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795963431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DKNZ4FA9n71vxl5dAyKGKEPfS7UIBORd5VhRkz+ic4o=;
	b=3DwlvhZ3Xp45hXQQ88v1Cl0FBZBGwdR8YI4+mi/kx+I/nvH1Fcj7Q4ZpC3VgUvAghF3K
	 uSiOQDGhB6lc3lUMXzlER1gXBFq50Lt3f/WkHR4EwsMtIbkLbXjxbS+pTyAuu0EPEi056
	 r+C6gThVFuZ1EOkmzMVk6mtLRr6fNClGZRC3ZsSEygKWXJdkpSqCBnPHOTWwgbqNJtuwA
	 PqnKlIvQJAv80qmVWPeFWX9HMrGsHmbzUZ5aszqxVmxalAeqPGeu0IUFj2tw6OebJNzBW
	 itTDXOFmykSUCq2hoCGEfZNAZV1MPCzI7coIfzuJmUtErB6RO+ftpAecwxIrc4F1EVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b3wHSJ9Y;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B5CA606A327
	for <spacemit@lists.linux.dev>; Sun, 29 Nov 2026 14:43:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B5CA606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b3wHSJ9Y
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3866a784546so13573984eec.0
        for <spacemit@lists.linux.dev>; Sun, 29 Nov 2026 06:43:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795963431; x=1796568231; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DKNZ4FA9n71vxl5dAyKGKEPfS7UIBORd5VhRkz+ic4o=;
        b=b3wHSJ9YhpV6GuefvfkJbEAV2fzfaL1kIsTKlGj0xqdEM6RW4iNDUSd3rHNRRtfhy8
         zhCUT8A1za6/6E0/LVGhft5+yUJD0n17Ntlqfa/4i/CAD7X5VXKsQcHDRldJ7X3rCbUv
         diALEm2vUI/cT83/PBDma6vfcl/5V336u1Pw9D0frv21EKlNUkp+eh9OFcZErlkUFDtT
         NiNXIQOGLdMDFThmf5TEgdHgs+jJLflEwQaoxh30DK5WHR9PcJuuxVuEkPPmHv8TH2Ki
         MWKQT7YbSq1wHUPRVRMDjOsSrGIBM3512PvhHKYG3DiuHQBcFfePajiAeMFCJj/h3uIr
         YOhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795963431; x=1796568231;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DKNZ4FA9n71vxl5dAyKGKEPfS7UIBORd5VhRkz+ic4o=;
        b=xqyEzKJ+Dqr/Lq84QHPPbTSk8aR3lZcOF+iKEEFOCudOnl04L0vZbLzVlwpj5bj2sw
         h6OTUHXzggcdF6qwra4WYHH8eWVcivqAZkp9Bz4DXUe5fxYF9Ek7h1s+WanJiwblBFCx
         iGnquyrCRFqEBwBFO5dIwacfj03+GB7PcnNVEH3nCfv0olLRQ1jSynp+zVtKt2neRQbM
         OF5f+WfI1EEgbXiVyZoWpCBOCUH5jIVrU6u+iWhF55gwhS4MNgAkXsWy3lv4RKMDKx4S
         JYw1nGrV3aOWhXAUNZZjyw57W/9+PuYtEvORHjfzoGgUMuqOLwV10TzwlZW/NKBS9vNk
         sThw==
X-Forwarded-Encrypted: i=1; AL+hErEtwtPC2UW8glloGOIoPCeDHIb2aQFd+N6q8LSPyxy8gwT6SttcfA8SEmhvuaqW/AMTU9adGHVATA==@lists.linux.dev
X-Gm-Message-State: APuU4Z+ggyW58JLTFUq8m2hxUX7d9GapzQGaCnMmssqi9b4C2CmpWFz9
	iAFc4iX+ojHdvLEpgz5Ls1rA9pbc4YXt3aV26dj5+zE/L8gtPZUlc4zi
X-Gm-Gg: AZFdTZd6jjyc+2wytbmJfqwh62iD2aYzZL06qvJxPbApyGuiHzRPsp0NCdYfqOHtUxZ
	xhhSjFCf7KKPYbP/X7pNuqBX+wCqtm9k/1wbMO4sTw8IX//kwJ77Bh67D9Xfj1eEuYvL4ufTpAw
	+x3TwYl/MtXdZ3MIbTwKW9MM1LM2Ea4MXjOYn2D+4R83AzSkCFX7FnQPdAA4F1eEgavBmOtOgCD
	iuoRn1LJsSwxRsBd0UYWqKSKLJ9N4fpyASNB+4uiL69LASuZEWsc/DuZrrsOgQU8do7KR2GkQHS
	bYsuqt93NNkCe9pShTrIe/bdf5WToA2E+dv7hfs6rcOr8bSz2tkQIMyZRqtiSMONhOn/D1TSfxZ
	SY5ZsBdJmionplhxr/Ic6nQQD3dGD255IT1gVKL3gzB4cVajANwhDwueRwAJOJop/uE6Y4a/X6k
	TkgggDsQXuCucOLUhoTo43VVWm1o7OuD9wHEst9smRjcp8O79JIQKGAJPcjJkP8oghBh4iSGBR8
	EWFUrkWFJ1GlZQQvFEA9sFI3fVEUsyyanj8LA2OgPaPOBc9cSepIzvqYqoQoknxaeLYi9EB9esn
	XUf6UFPgc1TeRSiSMh5jQ37hvx0xwo0=
X-Received: by 2002:a05:7301:6e9a:b0:37b:e01b:9f15 with SMTP id 5a478bee46e88-3857025f802mr31099912eec.24.1795963430559;
        Sun, 29 Nov 2026 06:43:50 -0800 (PST)
Received: from duge-G3-3500.lan ([138.199.21.246])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f6651e2asm17465018eec.27.2026.11.29.06.43.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 06:43:50 -0800 (PST)
From: Jiayu Du <duge1256@gmail.com>
To: srini@kernel.org
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	dlan@kernel.org,
	troy.mitchell@linux.spacemit.com,
	me@ziyao.cc,
	aurelien@aurel32.net,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	p.zabel@pengutronix.de,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Jiayu Du <duge1256@gmail.com>
Subject: [PATCH v4 3/3] riscv: dts: spacemit: Add K3 eFuse and temperature trim cells
Date: Sun, 29 Nov 2026 22:42:50 +0800
Message-ID: <20261129144250.3212056-4-duge1256@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129144250.3212056-1-duge1256@gmail.com>
References: <20261129144250.3212056-1-duge1256@gmail.com>
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add the K3 eFuse controller and NVMEM cells for the temperature
calibration data in bank 0 and bank 7.

Signed-off-by: Jiayu Du <duge1256@gmail.com>
Reviewed-by: Aurelien Jarno <aurelien@aurel32.net>
Tested-by: Aurelien Jarno <aurelien@aurel32.net>
---
 arch/riscv/boot/dts/spacemit/k3.dtsi | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/arch/riscv/boot/dts/spacemit/k3.dtsi b/arch/riscv/boot/dts/spacemit/k3.dtsi
index e89d2cc5ca8c..af1a758788ff 100644
--- a/arch/riscv/boot/dts/spacemit/k3.dtsi
+++ b/arch/riscv/boot/dts/spacemit/k3.dtsi
@@ -1439,6 +1439,29 @@ saplic: interrupt-controller@e0804000 {
 
 		/* sec_i2c3: 0xf0614000, not available from Linux */
 
+		efuse: efuse@f0702800 {
+			compatible = "spacemit,k3-efuse";
+			reg = <0x0 0xf0702800 0x0 0x400>;
+			clocks = <&syscon_apmu CLK_APMU_AES_WTM>;
+			resets = <&syscon_apmu RESET_APMU_AES_WTM>;
+
+			nvmem-layout {
+				compatible = "fixed-layout";
+				#address-cells = <1>;
+				#size-cells = <1>;
+
+				soc_rtemp_trim1: temperature-trim@1c {
+					reg = <0x1c 0x1>;
+					bits = <0 8>;
+				};
+
+				soc_rtemp_trim: temperature-trim@ea {
+					reg = <0xea 0x2>;
+					bits = <4 8>;
+				};
+			};
+		};
+
 		mimsic: interrupt-controller@f1000000 {
 			compatible = "spacemit,k3-imsics", "riscv,imsics";
 			reg = <0x0 0xf1000000 0x0 0x10000>;
-- 
2.43.0

