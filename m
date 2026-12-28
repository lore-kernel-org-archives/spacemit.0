Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469692;
	b=QK/9Zw1Z9l6BkdMHuvjt+AAbZ5D5P6tKzYyRH2gAXTLLQVd4THsHx7fp+oN92H2HH2p2
	 gsLf3blI+muKnBcWQMC67IVwEWASBEZDmhj6/N0HXQA9InWMWYq+CVt4uBvfF2pC4WkW0
	 czJSMaeaRoBBNrN1v6dvo+piSVzB/fzZ0Kc/zZ8eBpPINkpXUbgbpQrhl5eys8nqLstDZ
	 NsBAv4CJiQ38A6vFuNpdn+622S4+MbM92NDihh0kAxcZRTco/PBuHvy1/89hzF0jUV05o
	 9VGs4rULFoLIXF+iCtbZihquCWHVvpoQDdoWkjIcBch+85utoOP86q8LhPx7rWzx2Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469692;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=P8E/v+GVc9evwaIn94OH17j1arV4vMVr1mnCiX5RsQ4=;
	b=ENLzAIWX+WKSHNKqykl5e0ahU4BbN4mn3/3fDtuPIFpg2SkX/Vup8aTqIO3Tgc1u/AY4
	 mpVjfeshEMyChpbuKTRcCIdyjiabNHigh7kUAgtlW2QB2/n+VM9BMrzLEV9EAwYw+Xg48
	 hzpI7DqtpNsWyhgsu+1NgaKhwkSJ4gV4xdJkRJ2U7F1nVvPGpy2r44fDo494nulOED+T0
	 /ht4M3JytQI3MdOI+Ci2ImvoQuZkHvN4K/bz6/y855p+HqM0sz5R5sszAMlJLDyTKv4QU
	 /e77qQlqQWQhDS03Uk2JB6K+tXTkzMu9H/K8zuT32rQA/LeZ0m8NaQIqcKqGALFSkDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YtzrifRQ;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51184606A31F
	for <spacemit@lists.linux.dev>; Mon, 28 Dec 2026 14:54:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51184606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YtzrifRQ
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso2506101a91.1
        for <spacemit@lists.linux.dev>; Mon, 28 Dec 2026 06:54:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798469691; x=1799074491; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=P8E/v+GVc9evwaIn94OH17j1arV4vMVr1mnCiX5RsQ4=;
        b=YtzrifRQ/SrR0TWZoMpLwwiiQK9CmWSBSQRQQ9c59X5jS29MZCP+zs21/7naTK0P3g
         BSDL6PYvF/ayDbkk6Ow8CyzbS9n6VHXZcRsRKidRrv2lerv3zNj/zU3ua49UUmg1KVHm
         bsj9dOrGd0qYFltulnhzbRkzLmLUNVnsnbPI0mwIS6vwrW1fim3KS5n81xVLmwrcQrK3
         bzVPEnxXuIontA8oyy2Y/0n1pPyXWgZ2lFDUcyUskfUYGZqv4WD6PVsaoxIdEqQcAGMC
         gVjtyX0cArtFJ4LIPSn1Ml6IdhIQABecuuWlY15fUBJ3mmYGp28kNArUFiId7jB8k2Fj
         M8yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798469691; x=1799074491;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P8E/v+GVc9evwaIn94OH17j1arV4vMVr1mnCiX5RsQ4=;
        b=eB5Yhsrw2NSIRnDO5534QJ2rbqu87dlUAwt2FndbfmD/kjDN12eHIWxfoQx8YJLkFc
         jgaYwvoq1oHI9ifKgUfSfeknAAEHYF46kxHh9sVX3bQ740W4YTBO1t51MaThNf0BRQHc
         v39A68cBC3wdsAZV0fgWQGK6y6A5Fsb886nNQ0dGMneipLOVN+FgBwCLoxp0se3vRQoA
         9/cOojIurVeEQbSAnXhSwUSaLkzrx4pfZIcqbcN6q9eUAgDxBmNoogWbrgqkw3vE4XD4
         6l2W815OZKSMNt3g7NJzPop0laKacf+Zvi3gpL+Bjfj9vNMKJFtia8bjxV54r0a4wlHR
         gNJQ==
X-Forwarded-Encrypted: i=1; AL+hErH+fzzDk4W5hfvQcC4Wq0yYOVnay/439xhtigO3UXDiXNRIOWLLqu4Y20+DakkNETHnDdox65QktA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFzrIW8P7Z3qjJfbQgDjYYEk8WzpXg0o5sFAJMWTXMdtoTn6OJm
	35MG/vOb9BBUuSYpNdWwv+7U1aGBY+GLzuue2/u/aE9B1WS6Tm02bjvs
X-Gm-Gg: AZFdTZeEqtRy0JUGshHJvZTdFDhDiBiS0lbZ7gagV5F6JaLpHt9RTxsk8mgJkvH7Kpn
	yKRt4LWPr+14kv66JwUx9buSN+FEKCha/BhfmeOvmSMlDqzn6ftMyRvGffojA5KAi3cpbIfEyhn
	bPg6REmNzomKBqOE8NcYCpDnTxFG4sCO0j3p1ejC5W07qGHBS9AvaVaCH0X9SPGOYq5+uuOpiuG
	ShmNbQWZ96B+VasFcZ+dGg6W9MHYrSJz9Fg75CIlz3R5UrMMePC9aLPeMoSrAW5jhEYansWBUyY
	WDMeYi5z5BGcsRy4MTNO8rHuq+SR/nYHM+hYCnvp75wDf2kd/v+vBG8J/VR4wb63WAsByvXjbIa
	nRkTBfPtM5uUGYwbzQJpt5eDUdgsCzSnchqYxUZgs5Awk1oXHCmNh+cCPLLzH9kjxE+UxBSFhe6
	WEvuarJ6Kk0gGoMoWH3H8RUsSi1qfQgVTI4gAFkG3ZHROQb/Ig3KQ8tfOGdjQTRzsiyoNRCjHRJ
	bt6oOWoqmAmZ7iek3KlNl2EctmU++HREzgncolGYlVnaVP4jZdwOsZo4Zu3xq4vy+qotRzqs7t6
	XmrOTSOi3cyLndipMZg45sM4+5BSzdMa3rB48bGgMSTpIMvmIlYmRM0f8UoOJuPDgrDrSa8=
X-Received: by 2002:a17:90b:3b87:b0:3bb:cdfa:169d with SMTP id 98e67ed59e1d1-3bbcdfa16d1mr15003933a91.43.1798469690575;
        Mon, 28 Dec 2026 06:54:50 -0800 (PST)
Received: from duge-G3-3500.taila331c7.ts.net ([138.199.21.229])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcad1da1bfsm259912a91.3.2026.12.28.06.54.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:54:50 -0800 (PST)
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
Subject: [PATCH 0/3] Add polling temperature monitoring for SpacemiT K3
Date: Mon, 28 Dec 2026 22:54:31 +0800
Message-ID: <20261228145434.47765-1-duge1256@gmail.com>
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
The thermal and hwmon interfaces report temperatures for the SoC, VPU,
GPU and four CPU clusters.

The series depends on the K3 eFuse v4 series [1] for the primary and
backup voltage reference calibration cells.

I tested this series on a K3 COM260 Kit with the SoC information
patches applied. Both trim cells read as zero, so the driver used the
default calibration. All seven channels reported temperatures through
thermal and hwmon. Temperatures rose under CPU load and fell after
the load stopped.

Changes since the RFC [2]:
- Enable auto-zero and select temperature output before enabling TSEN.
- Explain the interrupt mask polarity, how to clear pending interrupts
  and why the driver waits after switching channels.
- Specify the interrupt trigger type in the binding example.
- Match the binding property order to k3.dtsi.
- Inherit the interrupt parent from the SoC node in k3.dtsi.
- Carry over the RFC Tested-by tags for the DTS patch only, as the
  driver initialization sequence has changed.

[1] https://lore.kernel.org/all/20261129144250.3212056-1-duge1256@gmail.com/
[2] https://lore.kernel.org/all/20261204142313.137015-1-duge1256@gmail.com/

Jiayu Du (3):
  dt-bindings: thermal: Add SpacemiT K3 temperature sensor
  thermal/drivers/spacemit/k3: Add temperature sensor support
  riscv: dts: spacemit: Describe K3 temperature monitoring

 .../bindings/thermal/spacemit,k3-tsensor.yaml |  83 +++++++
 MAINTAINERS                                   |   6 +
 arch/riscv/boot/dts/spacemit/k3.dtsi          |  50 ++++
 drivers/thermal/spacemit/Kconfig              |  11 +
 drivers/thermal/spacemit/Makefile             |   1 +
 drivers/thermal/spacemit/k3_tsensor.c         | 234 ++++++++++++++++++
 6 files changed, 385 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/thermal/spacemit,k3-tsensor.yaml
 create mode 100644 drivers/thermal/spacemit/k3_tsensor.c


base-commit: d6bcfc94eb4da6e089c5473970cd96727292fd97
prerequisite-patch-id: 46efc135593cf02c0fe0e4ecee64414c6a0bf4ae
prerequisite-patch-id: 90781adce6b9f5e27c5460e3e49b0fa28455fcd9
prerequisite-patch-id: 54588ceef7a5671170d430e464d41ea2cb1cca01
-- 
2.43.0

