Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469724;
	b=GCj85Q2JXuXvRajjcDzqV8m77LNEi5RgXNMgpMxsCDnX2FkT/TE6J6eWsvDXLHO2TzhO
	 lXqROTtZcvjLDEKupXthEc4rLepb15sFzZftE1OjCmNlfYo++cKYkViw2chXr/pLiDmv6
	 eP6yypIhS3jORzHgvcNLvWFOnU3V+QJyZ3T18ZT6S6neEBDhDcOxnDrd0pCrtBtR8BU/I
	 vKSXO6q+apoQW8MIw7Wc/0pwmLyk/JKDejNBdSK9uJ78w2JwUm3RXXXc09mci/noM+HgM
	 Rs+kIcxjJbmsKBfQKreegXTo1C8RgFpzAwvEosZlvgh2tqF7kUuUY+71pjLoTKCNNww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469724;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5RKsxd2Qc45eJ8jU08BFmuvdtsPyojupr4mundeCiSg=;
	b=A6gksIlLmYtTsyTs33RZYRCJbkMvFzZ4lCrVAEPI8b6xrCKdgB7dxtKdofGxwWxhIiuS
	 ThPaUXKbJukXzScXFohX4pbuUvo0IMR8CZ9uhr+CZaQNAm+SguOeuJc965Qq/jsr9wrLJ
	 GWAwKHCFgfmZqL7x7C9mKWw8pW3HRZKWp1IT9SFnJOJn1MhQMq6MF8tZ50jxVE9TIojwG
	 Uo98TkC1RNTNCxlkXApCs/vjjkjR3MRElKbX7pK4cKQN5BuCMvGIurWW6D6JKxZhpECpk
	 jneJj6/3FyX/7/C8PGXi4b8AUOXYSWEYVg0fwR9Sd7MkOjal66UbUIKfwCxublPkD7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hnBvBDIF;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D7F0606A69A
	for <spacemit@lists.linux.dev>; Mon, 28 Dec 2026 14:55:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D7F0606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hnBvBDIF
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3bc6a363646so742936a91.0
        for <spacemit@lists.linux.dev>; Mon, 28 Dec 2026 06:55:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798469724; x=1799074524; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5RKsxd2Qc45eJ8jU08BFmuvdtsPyojupr4mundeCiSg=;
        b=hnBvBDIFyLo1SezcTNac/HzFgKVMFN1MQ/WE73yGFPv7QI66rcdddE3lIduaVf1Vt6
         6oI0R3DuTZTMg/ckTLxx5yIioSz3H0F9g457IQZKyDPG5U3oll9XTYOsDg7t9XTE4qCx
         5p+WJ49mEPEGpsUDNjPrvha+w/0FyHNMHuJrAA4av3PqZLhRwUA8nUhLcjc4YvPuNWBm
         cP3tFddU82EcETiqOIhNK7Zpmlo3aR1zsRbwwlnNF+suw28Ypjs978ELmSYdhZrxrMhX
         ptIyEp8eq8Zb3tNOT38SgoLxhOj8lop4OY/7E2YjtMHzbcbYPZF7okFkG+q0snw9ZmDZ
         +SJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798469724; x=1799074524;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5RKsxd2Qc45eJ8jU08BFmuvdtsPyojupr4mundeCiSg=;
        b=AuOhGXTdtBzTRGLEOlcYINNW/ytswr6cTpeUON1quqojW3nM6Utq8BMeBSnYxZkq4L
         uynqmdT1tdBVrtzB2cPNOczaAzx9Zh0J6dzShxBVS4e2jpPHFd1RTi7Lg3VWH71bi+WY
         Fj+ZrgwMhnRRWEnbiU+M2wHLki5WPdymPgfqJ02MfGrjAm7L9WDkMzdH/JsdoWylvEEB
         Rr+TGeWGtzfPDPZYBLiwfWvvWf6ngJr/U0M+5JC6wdiNe2pZk0h0pUJ2n5KVZlYIgo7F
         JrcKGtw252WqoownHVMJ737nKhcUnrw3sGw4/6TE8CMLHgCsJCrzZfhV8riV9kSgqzJn
         vBSQ==
X-Forwarded-Encrypted: i=1; AL+hErG9F3pys8Kp3QSTuSVVLTRxJwa+m6r7fP3nqEaIkIv4HsewvAmmc7KjN1oPXhg6MOk8fWjR4pF0ng==@lists.linux.dev
X-Gm-Message-State: AB4q+uFep4RylJiZiQFV9kb1NfiV1h/H5D+2H+wlp1J46mT19oyPSpim
	LY2dbuBTnh8TjmnDtwz5o0oAGwkxY2faXEvzn2D9SJFWj7bB6V6IoOwi
X-Gm-Gg: AZFdTZf5wKq9QEZqGKWcp3DFxui8nNHXpyxQYeW+k3VUjXYjyqFAghb5fJNZMFooVcS
	wZv4yIKm1tJvle1sa2Tfe3fSJGYx9+qLRJci/G4VJHWadHjhq3TA4dz4M0BceCQnMu3lTlxkJHe
	0BqFiY00/2gUgQmtUrbLE4g3yVZVl1V5ckERxsYnJAmvfbXE1K4d+QIRENdBOS5rH3ekytEr1RC
	TsFQrp5x2s/HK7zTUsxdxxWKne3vpWMwtA+8DaORyuwybXkvQdXogDHAJ7rVSzibce1nwFkc+Nc
	uoTrM3FJZi06z0hB2Hf+rrLYaEi1ntVjg5G0ZrHFx3HBv25YyFRIc3yfUVC5BU+DBh6hyCLDiSd
	2c9jfLT+qrp05UfvpJqv7624YozDYb9r9V4yyXDaYeNBDvUPlnkdHt7ZvD9K7EieS2jHPgGDrVO
	5vUREUQ7YkwAT2dh5SLAwNv9nqA1nsAOPT4M32ruIY6l9ckcKi9y3s5L62IdkzeGiNka8fiHktp
	UNOw2OMHH2jzpTBNtAlTuCBABtnubcOjtu4CbmPxnMZLoMnKX5aH0kEN86HNhrM94Z1mOnlV73A
	2AvEBtdqENJ3nUJ0PaWMX1CI2H7wWK+/COVxMNF3bydPvLLincgWlVfiXL95pAYAPwvnUVE=
X-Received: by 2002:a17:90b:4a8e:b0:3bc:2c13:6574 with SMTP id 98e67ed59e1d1-3bc2c136dc7mr8150656a91.48.1798469723521;
        Mon, 28 Dec 2026 06:55:23 -0800 (PST)
Received: from duge-G3-3500.taila331c7.ts.net ([138.199.21.229])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcad1da1bfsm259912a91.3.2026.12.28.06.55.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:55:23 -0800 (PST)
From: Jiayu Du <duge1256@gmail.com>
To: daniel.lezcano@kernel.org,
	rafael@kernel.org
Cc: rui.zhang@intel.com,
	lukasz.luba@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	dlan@kernel.org,
	troy.mitchell@linux.spacemit.com,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	p.zabel@pengutronix.de,
	me@ziyao.cc,
	linux.amoon@gmail.com,
	shuwei.wu@mailbox.org,
	ipedrosa@redhat.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Jiayu Du <duge1256@gmail.com>
Subject: [PATCH 3/3] riscv: dts: spacemit: Describe K3 temperature monitoring
Date: Mon, 28 Dec 2026 22:54:34 +0800
Message-ID: <20261228145434.47765-4-duge1256@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228145434.47765-1-duge1256@gmail.com>
References: <20261228145434.47765-1-duge1256@gmail.com>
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

Enable the K3 temperature sensor controller and add seven polling thermal
zones for the SoC, VPU, GPU and four CPU clusters. Connect the sensor to
the primary and backup calibration cells in eFuse.

Signed-off-by: Jiayu Du <duge1256@gmail.com>
Tested-by: Shuwei Wu <shuwei.wu@mailbox.org>
Tested-by: Iker Pedrosa <ipedrosa@redhat.com>
---
 arch/riscv/boot/dts/spacemit/k3.dtsi | 50 ++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)

diff --git a/arch/riscv/boot/dts/spacemit/k3.dtsi b/arch/riscv/boot/dts/spacemit/k3.dtsi
index af1a758788ff..630f92e95adc 100644
--- a/arch/riscv/boot/dts/spacemit/k3.dtsi
+++ b/arch/riscv/boot/dts/spacemit/k3.dtsi
@@ -433,6 +433,43 @@ osc_32k: clock-32k {
 		};
 	};
 
+	thermal_zones: thermal-zones {
+		soc-thermal {
+			polling-delay = <1000>;
+			thermal-sensors = <&thermal 0>;
+		};
+
+		vpu-thermal {
+			polling-delay = <1000>;
+			thermal-sensors = <&thermal 2>;
+		};
+
+		gpu-thermal {
+			polling-delay = <1000>;
+			thermal-sensors = <&thermal 3>;
+		};
+
+		cluster0-thermal {
+			polling-delay = <1000>;
+			thermal-sensors = <&thermal 4>;
+		};
+
+		cluster1-thermal {
+			polling-delay = <1000>;
+			thermal-sensors = <&thermal 5>;
+		};
+
+		cluster2-thermal {
+			polling-delay = <1000>;
+			thermal-sensors = <&thermal 6>;
+		};
+
+		cluster3-thermal {
+			polling-delay = <1000>;
+			thermal-sensors = <&thermal 7>;
+		};
+	};
+
 	soc: soc {
 		compatible = "simple-bus";
 		interrupt-parent = <&saplic>;
@@ -894,6 +931,19 @@ uart9: serial@d4017800 {
 			status = "disabled";
 		};
 
+		thermal: thermal@d4018000 {
+			compatible = "spacemit,k3-tsensor";
+			reg = <0x0 0xd4018000 0x0 0x100>;
+			interrupts = <61 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&syscon_apbc CLK_APBC_TSEN>,
+				 <&syscon_apbc CLK_APBC_TSEN_BUS>;
+			clock-names = "core", "bus";
+			resets = <&syscon_apbc RESET_APBC_TSEN>;
+			nvmem-cells = <&soc_rtemp_trim>, <&soc_rtemp_trim1>;
+			nvmem-cell-names = "soc_rtemp_trim", "soc_rtemp_trim1";
+			#thermal-sensor-cells = <1>;
+		};
+
 		i2c6: i2c@d4018800 {
 			compatible = "spacemit,k3-i2c", "spacemit,k1-i2c";
 			reg = <0x0 0xd4018800 0x0 0x38>;
-- 
2.43.0

