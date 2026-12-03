Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269012;
	b=joiF1NJdHroLUJFdttaNAzsCmBUsO2+4Lbkyg7/gr7a3DTlzWCjtrNeox9njvNQb6LO5
	 3ofD3+fqWY10FC0vhfxZKniT3kJHVFGPHDQYI5QUvwQ9rfIX8ol4YeP9hVx1KjyaTqaPX
	 BMqE9JO40NgnIH6dlZSyJRdNi015RUJsZHWvGGpb37tUIU4pGPgXveDacBXMWDgSKMC+W
	 sfZVvCVpxwCH48zOJOuyIlyTSjwPl9Tya2DU2HkA0mYYVg/WuXH4CaQr8ZX6/ucbdbQIQ
	 t8xKYFgIEfXjB+Uk9lGMrVAcTIQ7LXDSYoldsYyGEy+GcvL4+KYmUzbCS51Ts5UHO/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269012;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=KpT7K5MJPm0o0U6Hyo0rPlDe2gpDuf/xXdRG1wZUz9c=;
	b=snNunUlNAsW9QExWHzyKEWbJHP4mdK2hyKqvY8pCGOMlwOlVPfAMuMq00zJZ+vRZ8i4o
	 s3/ligJ9yFty7QjYu6xmhzx2t89kuI3Y76veQzZFMv68zPRj/pTr8UpuMcu5ijD9r+wY7
	 XkvrrOvvEwn/bzwIXSIp54nA5oGXUE4yBcg8m80Qr+SDIR20CeuU/VUvXkBXaIheGrWdf
	 wUtz4zDOkt4MAaMmiZw9rddIGq1ouSK5hvIM8yrYOzUUWc9KaNGdqo5WdMT2ynRMwgODs
	 iiFYiNMUtI/lMmgltMdlGC7g5/6JjKya2RZ9qzqw0vzOEem1Mox17nEP4WgIO/PJATw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EM97k0T+;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A24BE606A322
	for <spacemit@lists.linux.dev>; Thu,  3 Dec 2026 03:36:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A24BE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EM97k0T+
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso9265963a12.2
        for <spacemit@lists.linux.dev>; Wed, 02 Dec 2026 19:36:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796269011; x=1796873811; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KpT7K5MJPm0o0U6Hyo0rPlDe2gpDuf/xXdRG1wZUz9c=;
        b=EM97k0T+vCXji0laQzdeKZXbp6lnu2ca9uHSlwL5IxpmMIckZYKQvtwCkmvRyd4w5H
         6CD1jMfTk4hMJBjhxEJR14bfLknfPelj01zEjB8IPLngwF6PNbGPMNaerAPRWhGS6Vrx
         81C01DfgRbU0OsfEIU6jOWj/fIQyERNaf3dYvvvmhzcvL3fIDHXvJw5PaL38yzYfAQpG
         flnYMAYqWpHfIfVxOMrIJmHe/mQwofTj8uQxgL3pmSkcK8Sj9U1aaTgcxhJ6BIRCo2qW
         f1MG136s63DmKuBl5eavYs1DVFpwGVfPKuXi/wbxCIhtMsaSl6JyYgsVsTOlcOMtBeX4
         Uzfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796269011; x=1796873811;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KpT7K5MJPm0o0U6Hyo0rPlDe2gpDuf/xXdRG1wZUz9c=;
        b=sk6lw88aJUqfLcZ7vTbZ5emGi9wz1ocDBNXLBGBagw1JQlr7eqiXHNTsySHGR0vgKA
         ymylqx7CefPGoe0n86/VnS54G9senI8/tdVIFRa4aPgDv8SlqtJ6N4fjGBOpJKvzGNLy
         jDhkKZZK2zKfzWMxrVtEQ+EqSSSNdtEhFXu3qWn+8KPVcPdsI0/thyrC+dWQ+EqoM5u6
         Waf9oLiqZ1LI/GX3/kMGNiE1s+pSNRHFtd54zOV5gcxycr8cu3X+Z6+XGYj4gBec5jMw
         +SIl/yoUmMpWRfJx8fxmdBXYuaEdKZ8rZVblorI4cKSpJhkCBH3/uEyaEm/b0q7mX3Cc
         pV8g==
X-Forwarded-Encrypted: i=1; AL+hErH1wv2VghGeI7hQfPiSh2iMtgcmEYB9tbxGrWZVQjKRhaJoddRQ/3BsRINj9tJixV0cjhaGd9YZ3Q==@lists.linux.dev
X-Gm-Message-State: APuU4Z9lGGoFOGNfR02DRGCzyezVxXm+IHMDou0lIGQ6dZ8pVmlJUpBu
	i15T2RpZLzCZw/pfliX0wlNRogB9Ay+7tbVqGCwg4QugLH4w86Onlf2b6wVeFqfD
X-Gm-Gg: AZFdTZfoStQZVFhesonhuWkpAv/n59YhulxSAp62k+HMTTliRZ2mnjFgvEU8A6rr3VY
	nc5Ex2GZmpIJtRZQtcV8K12j+bKmO2jg52pRucgsLAoqcZ4siSMeQXmVpWGSynF8fj1WNCHVv9t
	zf0XulLuMiJMm0G+aSSlI6zGiR3hLX2dd0ladHY+TPu1amHD1ouplFpzlqfxoMrximytKEffFSa
	kPd4PeSxz3KtfQwc0jGeF0NDdRc6OlIcqiD0NdJs5Hme3MsLfJxAjfkalI+RpvtPwxViYsmf97q
	KoBqdEdJlzCgzgoYMDFTXxrJT0fsprqChdvu2wOZTRYYDqYCveE+2fvgZR0tLUxympFwG8IXEgz
	WDCSoxEJqpqeB2+IzB3Up/5QypQmBbiNsWFicr9ERhMyI2Fu/mxGuDK05J/kWCisgPtwPZyqk89
	reckhcISlxaW6ctc05tna37OaKPnKGIMUQnG8wxHoWZwp8uog0tfodhS7Vs057EGeRFeRvHvYre
	ozvp1l58v79k/7vL1zZEBwemsFFQL/q5dcqzdh1HEAcXGboRWbk7cz3ha5vNXhKTcKcmgnhg4nY
	/ysP62F+hHDBOMliTZOTmnsakTY4R6j43x18A4dfWmv+
X-Received: by 2002:a05:6a21:a8f:b0:3c3:6f6c:aa21 with SMTP id adf61e73a8af0-4014b65c64bmr42843166637.11.1796269010741;
        Wed, 02 Dec 2026 19:36:50 -0800 (PST)
Received: from morise.tail.syca.top ([20.89.104.82])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cfc8829sm23229832a12.8.2026.12.02.19.36.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 19:36:50 -0800 (PST)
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
Subject: [PATCH v2 0/4] riscv: dts: spacemit: k1: fix EEPROM page size on boards
Date: Thu,  3 Dec 2026 11:36:18 +0800
Message-ID: <20261203-fix-bpf3-eeprom-v2-0-4e62be7bf32a@gmail.com>
X-Mailer: git-send-email 2.56.0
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
X-Change-ID: 20261122-fix-bpf3-eeprom-51ba6e0f110a
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796268889; l=4272; i=sycamoremoon376@gmail.com; s=20260926; h=from:subject:message-id; bh=oVqx0l/uoa2GbTA3toQIpb3YQQn04OHar4yETbas96I=; b=dxhvcrfdNCKFRZWosGKu9+Q/rBI+/3hhtxHCvHBzwk8ql1Tu+n0VJl3ns8EYhgjSBa1fQ8dnp 6yBZ4e+K/QPDWDQ5PJjYhaeILO8Fhf6mNVkg2o3nLgXqf3YXKUCrS8L
X-Developer-Key: i=sycamoremoon376@gmail.com; a=ed25519; pk=xO+BwE3DuX3uCUVEo06fonjJtjMp0vUdCPuPP450qO4=
Content-Transfer-Encoding: 8bit

The EEPROM page sizes on several k1 boards do not match the populated
parts. The BPI-F3, the BPI-CM6 core board, the OrangePi RV2 and R2S
use the Giantec GT24C02B with an 8-byte write page, but their device
tree nodes declare pagesize = <16>.

The BPI-F3 TLV EEPROM holds the base MAC address and the MAC count, so a
corrupted write leaves both Ethernet ports without a MAC address, which
is how this was found. Problem logs in u-boot are as following:

```
=> tlv_eeprom
TLV: 0
TlvInfo Header:
   Id String:    TlvInfo
   Version:      1
   Total Length: 18
TLV Name             Code Len Value
==================== ==== === =====
Base MAC Address     0x24   6 FE:FE:FE:90:1E:F0
MAC Addresses        0x2A   2 2
CRC-32               0xFE   4 0xDC3129B4
Checksum is valid.
=> tlv_eeprom set 0x21 "k1-x_deb1"
=> tlv_eeprom
TLV: 0
TlvInfo Header:
   Id String:    TlvInfo
   Version:      1
   Total Length: 29
TLV Name             Code Len Value
==================== ==== === =====
Base MAC Address     0x24   6 FE:FE:FE:90:1E:F0
MAC Addresses        0x2A   2 2
Product Name         0x21   9 k1-x_deb1
CRC-32               0xFE   4 0x14813093
Checksum is valid.
=> tlv_eeprom write
Programming passed.
=> tlv_eeprom read
EEPROM data loaded from device to memory.
=> tlv_eeprom
TLV: 0
TlvInfo Header:
   Id String:    TlvInfo
   Version:      1
   Total Length: 6
TLV Name             Code Len Value
==================== ==== === =====
CRC-32               0xFE   4 0xD4431C18
Checksum is valid.
```

After executing the `tlv_eeprom write` command to write data to
the EEPROM, a subsequent `tlv_eeprom read` operation which should
have retrieved "Product Name k1-x_deb1" along with other data.
But it failed to load anything because previous write was broken.
With pagesize = <8>, "tlv_eeprom write" through u-boot's i2c_eeprom
driver and the following readback succeed.

Tested on a Banana Pi BPI-F3. The BPI-CM6 page sizes were confirmed and
corrected by Junhui Liu. Correct the page size per board, one patch
per board dts, and the stable tree can pick the fixes independently.
So that's rather a quite big change, I didn't pick rb tags from
Aurelien Jarno Troy Mitchell and Anand Moon. If you don't any problems
with this version, maintainers, can you please add tags when committing.

---
Changes in v2:
- Split the fixes per board dts.
- Drop the BPI-CM6 IO change; only the CM6 core board's eeprom@50 is
  changed. The IO board's eeprom@54 stays 24c08 with pagesize = <16>.
- Add change to R2S board, since the EEPROM model was mentioned
  in a previous commit message.
- Link to v1: https://patch.msgid.link/20261123-fix-bpf3-eeprom-v1-1-df8cce6ef2b5@gmail.com

To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Yixun Lan <dlan@kernel.org>
To: Troy Mitchell <troy.mitchell@linux.spacemit.com>
To: Paul Walmsley <pjw@kernel.org>
To: Palmer Dabbelt <palmer@dabbelt.com>
To: Albert Ou <aou@eecs.berkeley.edu>
To: Alexandre Ghiti <alex@ghiti.fr>
To: Aurelien Jarno <aurelien@aurel32.net>
To: Vivian Wang <wangruikang@iscas.ac.cn>
To: Michael Opdenacker <michael.opdenacker@rootcommit.com>
To: Junhui Liu <junhui.liu@pigmoral.tech>
To: Chukun Pan <amadeus@jmu.edu.cn>
To: Anand Moon <linux.amoon@gmail.com>
To: Andre Heider <a.heider@gmail.com>
To: Rob Herring <robh@kernel.org>
Cc: devicetree@vger.kernel.org
Cc: linux-riscv@lists.infradead.org
Cc: spacemit@lists.linux.dev

---
Zixian Zeng (4):
      riscv: dts: spacemit: k1-bananapi-f3: fix EEPROM page size
      riscv: dts: spacemit: k1-bananapi-cm6: fix core board EEPROM page size
      riscv: dts: spacemit: k1-orangepi-r2s: fix EEPROM page size
      riscv: dts: spacemit: k1-orangepi-rv2: fix EEPROM page size

 arch/riscv/boot/dts/spacemit/k1-bananapi-cm6.dtsi | 2 +-
 arch/riscv/boot/dts/spacemit/k1-bananapi-f3.dts   | 2 +-
 arch/riscv/boot/dts/spacemit/k1-orangepi-r2s.dts  | 2 +-
 arch/riscv/boot/dts/spacemit/k1-orangepi-rv2.dts  | 2 +-
 4 files changed, 4 insertions(+), 4 deletions(-)
---
base-commit: 4843f6873f7c4835e62f2c73ba0fd538e57a2f22
change-id: 20261122-fix-bpf3-eeprom-51ba6e0f110a

Best regards,
--  
Zixian Zeng <sycamoremoon376@gmail.com>

