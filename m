Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795963413;
	b=05zQ4oWmqIueh83aeS8EhpXk4RPtjMeZGDiol03D0RUtsgjFLlm2h7t0oxkOVjPRZWNV
	 QkcSxe4SyYvF+3k78uI0eo7N6NZKB1k//zkKpX3bsLA6uL0yfL8A3/+8IEnn107Dwgt5/
	 HRfs1e+8s7Ret7sthMpBf4cv6y7LlXJ42zJPu8G8ieLlEB+yPuCi+iW5QievSrMXcy12H
	 E0n78sVSh6HSYVPyKrvnSSOEZKRAjSJGpbs6rZCY153sOXCwgsVeV9LKL1ixY6QEcH92z
	 r5c2qLSDW6pvxKKxLYqa6wVn1y0gB9jr4E95gV9hTD0G/vEN2F+adzSVNA0cRwqOH0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795963413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=82JBmQGWkNqLfVOPZN9HYSTLoUh+g11sNZnNKTMRfmY=;
	b=odWzLD5Y+ltVs0YqitdfKuS4NDRmcAlgA1geh7pynuqn9SowzkjJXBeEcOiJgxr8nRPS
	 nbV2aroATuCid3lzqeC/3ax5l2BjUnoD4ViP1CwwgiThs7hy90k3PjjVVYCHY3WS/6A+H
	 oMwxXZ6SGaW4Dd3Fqo8RAja1B/S2jA7OFhD8b4qrkXecq2o06SK17/PonP2OFh5NVU9WM
	 dnSbbEP3X3JIIMXUqnLff1J60Z70J+96OCqgRDOr9/1ETQ2DcfwFxw8vDsF/VJYk5bsoj
	 SXQaivR1Xydt7wHvU7VoCuU5bX9a94+ACjdG4hGBLvwAuLfjQLd+Zx1vUDoMBHa1skQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wPpB2YG5;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5022F606A325
	for <spacemit@lists.linux.dev>; Sun, 29 Nov 2026 14:43:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5022F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wPpB2YG5
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-385d8a00598so16161630eec.1
        for <spacemit@lists.linux.dev>; Sun, 29 Nov 2026 06:43:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795963412; x=1796568212; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=82JBmQGWkNqLfVOPZN9HYSTLoUh+g11sNZnNKTMRfmY=;
        b=wPpB2YG5yrQehK4F8aycLYqYXdjvx/Pc9HQ+Ed5za6WQKUifSB/QCJ30Dj2JsPe+lE
         KqEM09NWMK3FhPSBEhI0xERVqJwwDZMJI7Ue5GykUFdQ4YSNmAXw7yor17odpv0cizRu
         HCRD3RJMEP/e6v0DQqbpUiqApAJIbLM9ArMecyCeTbjGvdekPcPK9oDXHQ63i7gU2jsY
         S+37we7Z60PFaClwOE3K7etj6I5vTii1fpnRLzQgVpLPqZpg+TRzvErAA9GTIqG2VhEU
         IJGHsXVvySFKvlcclM9yJbUjSzdiJ9dBvpW5Id/NuisA+DtWYXv89RXmpEgFLyypbhLU
         qMeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795963412; x=1796568212;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=82JBmQGWkNqLfVOPZN9HYSTLoUh+g11sNZnNKTMRfmY=;
        b=odMeaK9GLUoLLjqHiBIAvQ5i19Rv8kR0c0eKRMn66vit1EV5NxemeiKTdddUSfWzTp
         T6NJzZJ32kilnOADRB0UPH3GPnbr0eWS9WkChAlnjaQ8mQkL30X1/ev8MWJELa7rwvmQ
         amTpsIDXTstlzxWoWca69Jpqrk6cDuKV+9w0wl3j1pmqmKhJQV1uqbQHJ1sjX+P4zGW0
         m9qVhEyLFhRF+6/bk4Bdq+U3PNmAnELm6nJT0mi5/Ro7K+499lg/c89F8uJN/PiHUjmY
         POWsKamW9dYxQc/xv5D6oryESLqcBV3Ix//VnhohSfXHPzjMDmuDri6MEsN1r/HmESVJ
         KqDQ==
X-Forwarded-Encrypted: i=1; AL+hErHuqxVGeugXVpZ/mLmCxfxlwpDEvSPkAIFrBs8ghIHYfJqDzsCEaX5Rj5/HTInUz4SGI/82zA0M/Q==@lists.linux.dev
X-Gm-Message-State: APuU4Z9+dZP8XUFPYtwMK/rigVskkS9SAYHkI2XjyXYK71bSmZdZugX+
	UCzmzsZGbNWIo9zDdmUbdHjPM85ovW+WxNYoW9hk/FE7I9HDRQ8ZH223
X-Gm-Gg: AZFdTZcSXhBzSp97QSlbt0EqGPjPx+R8bWUpMQV5YQ5qYR6W3jssZ/KsHCBQddu+2AS
	n0k1IwiOCREfSbzFPw+4o4WPSgQzY4miRrWHTi1F55vHFNUeU7PSfrSFyb85BivTxC63gMUIwkX
	JoF5Ianu+jzh9B+/jBL3JIcfmsmEZ/aruBVoeWDD//e2KZWHjMCazvGcWeVImvMWs5cFA73BGEd
	wQAMW9I7wlNBp8/q1EimddCIVbTyrA4EKXogZTpx9ULMPDYW9w/aJJCO8x0il3vmnrxTKDBpmvD
	NJ+7Syj06r9KeDM9+p+nRcuLyNEdRDVrMmRQZfjykQuTXpTDPboQ006iYFiQ8qR2XkamO4ukyki
	lPmi7aW4y4D6LjVt+CcnNIp+t9IQmHNGnHrPC1KOUir6G44cXdlZOeLk2U2W/28uWpdK3rsSvd5
	jX9hFRLJhZ6y3GWZ57RXIwAkt4UsIOJ0pZZws9pgM56YHvyMIroDSRRRS/EuNazQbVryw1oaICF
	yuWd2Yf62PleXVUw5MhNsQ+7yECjRnLhjEx3MqBvB99JVMaSvfib3HzfAlwe/1ZUi8A247yQBd3
	9+jZ5Pj1/1BXU/J3ogN3u2V4YXjNJF4=
X-Received: by 2002:a05:7300:7316:b0:386:c5d3:7300 with SMTP id 5a478bee46e88-386c5d37603mr22967841eec.12.1795963412243;
        Sun, 29 Nov 2026 06:43:32 -0800 (PST)
Received: from duge-G3-3500.lan ([138.199.21.246])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f6651e2asm17465018eec.27.2026.11.29.06.43.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 06:43:31 -0800 (PST)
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
Subject: [PATCH v4 0/3] Add read-only SpacemiT K3 eFuse support
Date: Sun, 29 Nov 2026 22:42:47 +0800
Message-ID: <20261129144250.3212056-1-duge1256@gmail.com>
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

This series adds read-only NVMEM access to bank 0 and bank 7 of the
SpacemiT K3 eFuse controller. These banks contain temperature calibration
parameters and other configuration data.

Tested on a SpacemiT K3 COM260 Kit. Both banks returned the same data
across repeated reads and five unbind/rebind cycles. Reads from the other
banks returned zeros. With the separate K3 thermal series applied, all
seven temperature channels resumed reporting after each rebind.

Changes in v4:
- Restore the explanation for excluding the root key and SSK banks in
  the driver comment and commit message.
- Collect Tested-by tags for the driver and DTS, and Reviewed-by for
  the DTS.

v3: https://lore.kernel.org/all/20261122173810.2409146-1-duge1256@gmail.com/

Changes in v3:
- Use an exclusive, managed reset and assert it on detach or a subsequent
  probe failure.
- Use a 512-byte NVMEM space with bank 0 at 0x000 and bank 7 at 0x0e0;
  cover the other banks with keepouts.
- Update the binding and DT calibration cell offsets to 0x1c and 0xea.
- Clarify the shadow reload names and remove the incorrect reset comment.
- Drop Conor's Acked-by from the binding patch after changing the NVMEM
  address layout.

v2: https://lore.kernel.org/all/20261116075423.1519438-1-duge1256@gmail.com/

Changes in v2:
- Trigger a shadow reload before polling FUSE_READY; fail probe on timeout.
- Enable the clock only while accessing hardware and leave the shared
  reset deasserted on teardown.
- Explain why the root key and SSK registers are excluded.
- Use an aligned __le32 cache instead of put_unaligned_le32().
- Drop unnecessary Kconfig dependencies and the bootloader initialization
  requirement.
- Use devm_platform_ioremap_resource() and align the register definitions.
- Enable the eFuse node by default in k3.dtsi.
- Add Conor's Acked-by to the binding patch.

v1: https://lore.kernel.org/all/20261106060525.346873-1-duge1256@gmail.com/

Jiayu Du (3):
  dt-bindings: nvmem: Add SpacemiT K3 eFuse controller
  nvmem: Add read-only SpacemiT K3 eFuse support
  riscv: dts: spacemit: Add K3 eFuse and temperature trim cells

 .../bindings/nvmem/spacemit,k3-efuse.yaml     |  63 ++++++
 MAINTAINERS                                   |   6 +
 arch/riscv/boot/dts/spacemit/k3.dtsi          |  23 ++
 drivers/nvmem/Kconfig                         |  11 +
 drivers/nvmem/Makefile                        |   1 +
 drivers/nvmem/spacemit-k3-efuse.c             | 206 ++++++++++++++++++
 6 files changed, 310 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/nvmem/spacemit,k3-efuse.yaml
 create mode 100644 drivers/nvmem/spacemit-k3-efuse.c


base-commit: d6bcfc94eb4da6e089c5473970cd96727292fd97
-- 
2.43.0

