Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394209;
	b=D6vJlg5Uq2qFa+UHfQ7Fc8Bg6c78terkZwFreipRZ+G6xJZ5U1poIdfMIwyjws0rcIy7
	 /GTpGe8me9UTqWbB3nl+B9mluALommPm8WrHi45r7zbfYQeiFoC/hcBLEwh3lTyrusJhF
	 Yw6G1nMDoZD0cWoMbOZC2dS4FlpTQqs27OIM9KLOCzz31nwtO874ib/5X3NvqcuZQLcXw
	 7pGfBiQX59zQPBKhmWs2q+KVjC5Hv/Yn11lRcRedCeYy2gwRNEdNoOxGnK2NDIroTO4PK
	 hH2CPbA5oah3rt5B/A6HEL0y4wAOq1jHmy3leQYlBGQOqAKgVlTWdUBgPWTaGm848Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394209;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kW0CCa2N8r1womBNpVEzxGc8jEcZJARh8+J1RKwkTbE=;
	b=OYyPyNOl+yg2pdMXQ3pGanGJbmOH6MT4M5VXNvqtkBbkA+GDSHmzR+V7XnDvpiG1TFdo
	 VMGALwwE+Dw4sQvLWzQz4l/r6cg/ST1ZXTa00jvxU/1/szvUSn4JSPXFtyFjNn9waMJ/0
	 W2EitRgwRTggMNQZOMhA02lfSIhMu0Ria6GqQehgiONLFiFajqgG1gzeJ4gNSG/D1IQid
	 kYcZmpIV42C2oAP4ZjYG/HdPu7FOc1CfdgzZCPhvZ+TCpcYyDWUjsoPjC9FWhDgDnbeyc
	 8cvrmdEXrp0zrTivIjICQJUrDKXSeqogw3YfK7tuNqcY9M1pZCH72/4Pb3YPUNJIAmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dsU90zH6;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C856606A32F
	for <spacemit@lists.linux.dev>; Fri,  4 Dec 2026 14:23:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C856606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dsU90zH6
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b487f44ee0so678496a91.0
        for <spacemit@lists.linux.dev>; Fri, 04 Dec 2026 06:23:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796394207; x=1796999007; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kW0CCa2N8r1womBNpVEzxGc8jEcZJARh8+J1RKwkTbE=;
        b=dsU90zH68odZdl4GdX8E95esFfeppuxRV7YFNWxVFw9kXKJ9PNUFtXVjE4tS6roOnu
         BbsyFxZ/zlXv+uypc9NGS/vmLF0W+XhSPaSNAYVH5eGOrM8Z08JZf3QWteFIIxpby0Oq
         WNzs38uw4pLdw6POuOlx262W0EdWkTBOYdeyn/S20JpLy/XbFlkceg95swOAjD6wRO4u
         Qxrh7Mv3AsFJFcU2MZRkj3Yiv516xFSUWs0uddI/b2gJn+dbWyJkeaNqo5LzwGzG2bw2
         YRZX2G/Tku6ZjuU4XeRooVFBYx/62SGHDNLjWCPNYl13UKD3MU2AYoP6pAsp7yZ12NTn
         kjrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796394207; x=1796999007;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kW0CCa2N8r1womBNpVEzxGc8jEcZJARh8+J1RKwkTbE=;
        b=UuWDQ4Trc23cDgdWoqQWjI2qLSuWH455NcX2AsG+zChB1k+MxiBCbvAyEKmmpV9c3G
         xUytDcTNCohnUuGaOAidD70LSOBo4sB+VTUdrDDnpEk0gAChN12qZ5s7F3/ZmfND5I+w
         rkvdypA+TJ0ItpbnxZcUppq8uIOhxbKev5tHoGCI7d+I25TUJsER1GESZYQP7vMIm1K9
         JO3O35igkCETSxB1NiPX2ali+h8fdUFKBwZaAM47+lSZIao8T7exXyXTML3cOyyvY8X/
         8MKJN9fevmmcjv4SJbcAKZ5JGHzCWZxTXS5z/Qb7DYWMVCib4NLY85bjzRRGBtIzqw3T
         Crfg==
X-Forwarded-Encrypted: i=1; AL+hErFHkByN3HdUX//FSierZ53JT5BQoknE/zF436RNEXhIYs55cFTt6I5jxRUfetVouxGnEHjZXuRXsQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHwSkUpEEh6bwrWPu4OKv+fxWU6TD36GcGEGbMN6gVvmjRT1U7h
	/LWpkD7l56P6YRAimv6LBB6muz4yttUjQfU1lFxh0LHModAcUgJHYVH6
X-Gm-Gg: AZFdTZchxDgeCxn3CRGN2An6bxjz7U5//HRdq2cANo1tQ8uDzB1YX2wXfgadw6WI+Tw
	zUT65pDwMxCHuKFCkvr3m0mg8inujRC5GgCoaWOI1sEdBi7V1i/DWvMSkXDVF5CUEqWu+5j+riI
	TIOhyABTn8Zho1qZcXR/XWF0uxHH1El+hbnjwUBUOv5eU2AiBUIOijVwQ/MOs1ce868vWtedpdL
	RfAw4vtY0QUpzMf8OZSDZiao1kV6XSHHlZHVBFpekC8+SI0OEPPyjMFSSQPFz4Fece28s6Bi3of
	d884dwI1YxfstwbIpqnGoGhbqJPudIUiJ61PCfX2FfzQcOUtnoNI/kPSvRTNsbbgXWtVEo3wccU
	8SA7em/0TGZ8eeIvFJiWLF0af4PTqv1g/G+X4RilzJNaAK3gkP7UTfaFpby/ov9A7RdqtSxCobo
	l4Bj6LSBUHZa1aB0M0kGDvlAi+dhscisrnCSTlaQridTI4kggYq31p7youbmMleLHE8RLhWiogl
	IYEpXJgy8d7A8iOILIFywBA0NzMUDsfOT39iN/bt/3Lx6YZWd/yU8rntUt2YhT1oaFdqANUfCe/
	lVd7zaY5M/QC9JP4otumpvx63ONt85bH
X-Received: by 2002:a17:90b:2b8f:b0:3b5:67cd:80a7 with SMTP id 98e67ed59e1d1-3b5e0653b5fmr1771805a91.17.1796394207101;
        Fri, 04 Dec 2026 06:23:27 -0800 (PST)
Received: from duge-G3-3500.lan ([138.199.21.246])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5dfeb6e33sm1698969a91.3.2026.12.04.06.23.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:23:26 -0800 (PST)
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
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	ipedrosa@redhat.com,
	aurelien@aurel32.net,
	srini@kernel.org,
	Jiayu Du <duge1256@gmail.com>
Subject: [RFC PATCH 0/3] Add polling temperature monitoring for SpacemiT K3
Date: Fri,  4 Dec 2026 22:23:09 +0800
Message-ID: <20261204142313.137015-1-duge1256@gmail.com>
X-Mailer: git-send-email 2.43.0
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

This series adds polling temperature monitoring for the SpacemiT K3 SoC.
It exposes seven on-die sensors for the SoC, VPU, GPU and four CPU
clusters through the thermal and hwmon interfaces. It does not add
thermal trips, cooling maps or interrupt-driven updates.

This series depends on the K3 eFuse v4 series [1], which provides the
NVMEM driver and the primary and backup voltage reference calibration
cells.

Tested on a SpacemiT K3 COM260 Kit after a cold boot. All seven channels
reported temperatures through both the thermal and hwmon interfaces.
The test kernel also included the separate SoC information patches,
which are not required by this series.

TSEN CFG bits 25/26 still need clarification. After enabling the sensors,
the downstream driver [2] sets both bits, reads back CFG, clears both
bits and reads it back again. This RFC leaves those bits unchanged.
I have asked SpacemiT what these bits control, whether this sequence is
required, and whether there are any timing or readback requirements.
I am waiting for their reply.

Feedback on the initialization sequence and testing on other K3 boards,
including the Pico-ITX, would be welcome.

[1] https://lore.kernel.org/all/20261129144250.3212056-1-duge1256@gmail.com/
[2] https://github.com/spacemit-com/linux-6.18/blob/k3-br-v1.0.y/drivers/thermal/k3-thermal.c#L242-L251

Jiayu Du (3):
  dt-bindings: thermal: Add SpacemiT K3 temperature sensor
  thermal/drivers/spacemit/k3: Add temperature sensor support
  riscv: dts: spacemit: Describe K3 temperature monitoring

 .../bindings/thermal/spacemit,k3-tsensor.yaml |  82 +++++++
 MAINTAINERS                                   |   6 +
 arch/riscv/boot/dts/spacemit/k3.dtsi          |  51 ++++
 drivers/thermal/spacemit/Kconfig              |  11 +
 drivers/thermal/spacemit/Makefile             |   1 +
 drivers/thermal/spacemit/k3_tsensor.c         | 224 ++++++++++++++++++
 6 files changed, 375 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/thermal/spacemit,k3-tsensor.yaml
 create mode 100644 drivers/thermal/spacemit/k3_tsensor.c


base-commit: d6bcfc94eb4da6e089c5473970cd96727292fd97
prerequisite-patch-id: 46efc135593cf02c0fe0e4ecee64414c6a0bf4ae
prerequisite-patch-id: 90781adce6b9f5e27c5460e3e49b0fa28455fcd9
prerequisite-patch-id: 54588ceef7a5671170d430e464d41ea2cb1cca01
-- 
2.43.0

