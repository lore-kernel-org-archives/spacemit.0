Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269023;
	b=b7qU3yz5yTRzs2XEkJ6Z7UffYZsMLhVZT7emPh6pScbp439MmGHnZ6i+AlmKyMt7zgI6
	 O+CyqyzTHKSs5J8k6mjTwqY0sOeMJQpP81PHlNhB2pMper6/nSPHtdNQIDvtERsQPgKtq
	 P1hYeoZ73U4D/ErPXdVCx5RHilNAskHi5FJEHYvqNZVi3G74kdozOCP0SskMEr8w29eNN
	 joIj72Q2rkF6D8D3z4+MwBNXqLZLMR6bpSF1iclS4nUzHNyHY18PeZ4SZ9erp2MHVn6ok
	 Gp9eIHfb+k0VONS0g6ThamBB5qRYUB7yfsPu5K1yaaPOIdxON4brQuyqQ27oja2lkig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=rJZ9OzDJxgkaATAHfpXlFa5nkeDnNrU3dtkHaHoTvxo=;
	b=JFIy5lvAPaUIGz4yeEOtoADhWuTaGqzQXW+TTdgwf1IDeu9H71zBqQ1Y5HtYeZRMsvKx
	 7wd6wa/yM0N7BQeI/a1WbwICqJx5PGDsH3CgfMq7bXlkkvmJd9GBFuEDTHvaAkZEHIUoj
	 XdXdYN/EDJc8y+RPWWw6zsiuwlN5bPJ6JH6VNig4ue+Uj5UOMNaNfJPD92C9Y691W/Fbi
	 mxCu3w5UMXjhfgfnHsGaNAZ3/PdZWxwTbzM7xRLUF7zPFhbO9jizVRejSGESVf2HZJFgg
	 ExXLidad4Cup3pO2sA0RLTsagUyngIMt9Pftqh3PQAVn0kRxX9RGjLkN07wkYLUE0Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cVNbPwvc;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85A14606A32C
	for <spacemit@lists.linux.dev>; Thu,  3 Dec 2026 03:37:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85A14606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cVNbPwvc
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b487f44ee0so6600645a91.0
        for <spacemit@lists.linux.dev>; Wed, 02 Dec 2026 19:37:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796269023; x=1796873823; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rJZ9OzDJxgkaATAHfpXlFa5nkeDnNrU3dtkHaHoTvxo=;
        b=cVNbPwvcavKt3icSHlihbXUHbBs1pPssw01jRx/AwE35uVGNzKiwRE2IjQKRIyTPEI
         gUakeEqkrKnTlTX0pnxj807WKeV9zsguJNCY3ZlRt9bYJ6vPdhoUYtQFtBWUZsMB8QFg
         202AfrxBWxonwYsC6xGKK7XL0ofTM3Z8pSd+Vt7HldIoS29g/lwi2ijrw/45CW5/MH0i
         Eo/Y9wwe1s2lkzaYoAnGoSBd5LSZ+a46FHP7CNFycvRDOOKEaSCFKPYA85dyZIZv/E1N
         VRZHAILWUB3sq7IvGc4dEkNzEuO+lqxTqQJqkr3W5kWG8ulYXAyzo4HXcErYEnDYRGI9
         X/PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796269023; x=1796873823;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rJZ9OzDJxgkaATAHfpXlFa5nkeDnNrU3dtkHaHoTvxo=;
        b=B7cuaTtEtRcyNVjvqQcK8Go5l+jNZuWmDWD2dwhYjqHbEzfmSV1QRAjbi/Nqm/+ooZ
         JALOM62YUGOWi9Q8yV4CcUIOLQbYNKbFwiGkDNiJYMGgkE9i1ERTERKimnlnA9TPzyix
         clrJjnuLZFwwZ9c9rQAn7QF3VstJC1pmW40rAKC1rxL4yz626/srXv5Y3XDj4ykEuxda
         JYi2ScogG/viaFOZNceyCYdKfenzRj+cLEv/V9fvdKikRbw7vydRJ9SdF3OVZ8S4AlMI
         Oqh5nKgGYcl5re8HOIiAmZSHCLo1trkn8ZdvWgi7uNeHu3++b8+uDGANDwJ2pc//1sSz
         Wz9g==
X-Forwarded-Encrypted: i=1; AL+hErG9hXfqnyxLRZ4F7iyZKudbB15i4NW6zw66wIjA+DmPQForhgj18en7MO+WEuWexAqceIQLhlrtDw==@lists.linux.dev
X-Gm-Message-State: APuU4Z8ky16YI6jmv3ZDx88380Hzn3TRHSOZW+C1EAfOSfBSFkwRtGjc
	JQHkFXIkLkBr8CetCKtHncbHhV+gOdD0miUKylDX05ZX3pG+WZxZY3GN
X-Gm-Gg: AZFdTZctDZTwEMkIAtrWVdU6tJiVVMl1ONFLX4VP7kPovZfDBn8bDKjfRcyrlBceCAs
	jaatVmOGcxZ8UqjHloAGPjhgSuRtLG0OWDkU5OS0E4cE+9PuW1CHgl1A3w5RNDl3OXyJK7ZJLqL
	vmM6YLhCqVrZPtU6MIjxqm4GrcYzLat7gU/UZkEX5FPc4UwFS1T7uJ4A2M7msF6nUwEqw4Y2frU
	ooqePBBm61r8b6gjAKL6R/WvslcBnpDhlrP7Qactl19bPXLxl0LjXh8C6UHZQiAbbcYytdZ8COv
	HJbJBXelpHCtIHJnchqk1dleZBOja6KWXGrmFhpy9pi8JQFBhKF/wQ6oxw/lE8Z/Iq2ZOZeR4r/
	/4p44LgNeUhAR5d9OKdl9DRry9FBlggem7Ak4iRulTRx9ifMXKKG9OgdCrq2//tdjXCxsD76DIQ
	rpUQiremgd+S6IGPvgVB3CuEqgfocoSenoASzOLRZygmKuwbsLV5r+6znp974RIDaAeIWCLSCdn
	kNB/oDymK73TZ5F78k/KuIrQWq3XJsex0HdP1fnkd5UCEoMT1Wxf/Ddq0umjk3UZpRAuPCMPXEU
	Xdt/QnbhPKEcTSR+Db7HSyud+7vcqCydF/zhYAbzgPZF
X-Received: by 2002:a17:90b:4fd1:b0:3b3:fc1f:a5ba with SMTP id 98e67ed59e1d1-3b41cafdc52mr41833269a91.44.1796269022624;
        Wed, 02 Dec 2026 19:37:02 -0800 (PST)
Received: from morise.tail.syca.top ([20.89.104.82])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cfc8829sm23229832a12.8.2026.12.02.19.36.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 19:37:02 -0800 (PST)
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
Subject: [PATCH v2 2/4] riscv: dts: spacemit: k1-bananapi-cm6: fix core board EEPROM page size
Date: Thu,  3 Dec 2026 11:36:20 +0800
Message-ID: <20261203-fix-bpf3-eeprom-v2-2-4e62be7bf32a@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796268889; l=1022; i=sycamoremoon376@gmail.com; s=20260926; h=from:subject:message-id; bh=UlYD5LZ4OadP95lRRuCug9/Svrmb4iBPtMWDNlmTlwE=; b=3HyNgCxJ111zngswszOzazOANGFopNsAyGypUD5bqwtnyGX1dpDSNjg/lnYO6upxkUrcZXwBv XBFAL37GY3tDkYiMk5le6I8M0I/FTaQ1TPlfLzfzKdY4EymakUv78TJ
X-Developer-Key: i=sycamoremoon376@gmail.com; a=ed25519; pk=xO+BwE3DuX3uCUVEo06fonjJtjMp0vUdCPuPP450qO4=
Content-Transfer-Encoding: 8bit

The BPI-CM6 module carries a Giantec GT24C02B EEPROM on the core
board (eeprom@50), with an 8-byte write page. The shared dtsi declares
pagesize = <16>, which does not match the datasheet.

The IO carrier board's eeprom@54 is a different part with pagesize = <16>,
it is left unchanged.

Fixes: 46a8c01700ac ("riscv: dts: spacemit: k1: Add Banana Pi BPI-CM6 IO board")
Signed-off-by: Zixian Zeng <sycamoremoon376@gmail.com>
---
 arch/riscv/boot/dts/spacemit/k1-bananapi-cm6.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/riscv/boot/dts/spacemit/k1-bananapi-cm6.dtsi b/arch/riscv/boot/dts/spacemit/k1-bananapi-cm6.dtsi
index 81c40df2a366..ee8dd0e6fd5f 100644
--- a/arch/riscv/boot/dts/spacemit/k1-bananapi-cm6.dtsi
+++ b/arch/riscv/boot/dts/spacemit/k1-bananapi-cm6.dtsi
@@ -72,7 +72,7 @@ eeprom@50 {
 		compatible = "atmel,24c02";
 		reg = <0x50>;
 		vcc-supply = <&buck3_1v8>;
-		pagesize = <16>;
+		pagesize = <8>;
 		read-only;
 		size = <256>;
 

-- 
2.56.0

