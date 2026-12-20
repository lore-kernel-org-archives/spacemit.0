Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797774232;
	b=0gxhnh6T6I2lNAMLVQYfmuR3hQZoVzqnW8Wz2RROFaQFmZR8IuU8OBeL3qPN9cDilyjq
	 +0VqTnHTvIeNjPfFj+rYmgLlfIRZ8yILVzgIWRguT4SZsksCYwLXDn1RVvdClbvy4juic
	 OnWUQ9hoMGlXUq56Bmq1peSW4l6m/AwocJFIlqRMuvOXSQjY/B3yZ3Im2bc2xn31aCUBt
	 JitUe0TYOdgWXwPMPFzAZCoM9QGzIxUiqBrdxi1zqDtA4AgmA80F7Sey6dMH5AIvy3E5T
	 sFa2lvnHZ4SIv252JuehPSANtJkVsVkmQs9xq4HVNRavZl4+/srAHSTzsmFUpQashCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797774232;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=j6by3Ezy66q/FmkyNlp2vIQ/pi5Vx9tpLN2faqeJZ70=;
	b=B+YfeBBM49l8OcIXsjX+18t4IQts431EZ254s3vYOC1mlVx4ysBlysNQ5i57a9xTDxIY
	 Pa5n9ZBNCRTw+OIz1wVEb7iiNx9kiId3iTjglhtLmx+d6W/CUvUj8bGMr3OH08R4AxBAG
	 Jv0azSAQUNC+uWlvlick5wKlBLYxUc6qu5YgQPd/5gMNK8bBIjRoA778/ATfUuEt7eqUh
	 3xXwkVGbia5fwEXwby4bR4DXR6LcINC4PKITT27pi7yvoTlZ9F5rcPLYGz4U89DjQ7s1x
	 U7JOxCBPs//R1fWR9AiUBr5JN0P2U6469KxqGwzNehEGBSHMKIbLOVSYtyI5QtAow2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Blu5C12T;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=brbYFthd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2315D606A332
	for <spacemit@lists.linux.dev>; Sun, 20 Dec 2026 13:43:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2315D606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Blu5C12T;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=brbYFthd
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK9pGjn1242406
	for <spacemit@lists.linux.dev>; Sun, 20 Dec 2026 13:43:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=j6by3Ezy66q/FmkyNlp2vI
	Q/pi5Vx9tpLN2faqeJZ70=; b=Blu5C12Ti9LrjmgR1mFlkBpOGf92N7H7nBj7/E
	iOk8Tz+9p+2/SnZBD3lxex6VmG+cTauubME91MS+TSYN15prX3mRJxUugEvT4WCY
	tdZKx/38+2PkDyNGXS1rkool17YkJKGv+gLnrirLpZrOInXAh7fs3OL+FMra4OxM
	qwQeyrXh1xtzszrnIbKmD1aiMhugywtMcCqpeGIrSyl9BDfxPB8gH519HjF/Py78
	mcb3hxO82s3ScN9BNWA4s+tiSiUP8cbWdNBTIe3QSh1AUK3kA26ap5rXfYic49Zw
	a3sdps5g3l5yMBRJuafMUmcDhTJw4kd4PdkRin8ay70L9owA==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk3k312x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <spacemit@lists.linux.dev>; Sun, 20 Dec 2026 13:43:51 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b7560321e0so37743897b3.2
        for <spacemit@lists.linux.dev>; Sun, 20 Dec 2026 05:43:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797774230; x=1798379030; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=j6by3Ezy66q/FmkyNlp2vIQ/pi5Vx9tpLN2faqeJZ70=;
        b=brbYFthdDlx1Y3/waXYvyxFcUEeL0pbGSmrXdo9K0a08vPW4M7qn8fqibYQ/ALzzF5
         FaotsacTv/R/pVFzoo+wZaP10OXkB9nsPRfcRj1XsxfRJKOnaw6IJhqY9OoAbWdhIzk1
         VR4Vg4gfdx5Df6ezuKDEscGiLz+5WtSYh3y27ah5Kn6Hl0Ek+TmH82YY6nBxdK1OcJXe
         bd8Jym48I/kgFaP1gtHdzPlz5xEdTRM+CuwibpBN+63G/5mPOUAUj854mM8LNZjDYhrH
         2W2CjLRjoAIutL+2Hc+S3Vnte8dWEHCqe3lDUpQiIhYWS/DoD/VBsJaEYS7g4kSU02Jj
         ou+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797774230; x=1798379030;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=j6by3Ezy66q/FmkyNlp2vIQ/pi5Vx9tpLN2faqeJZ70=;
        b=tHL68xtUi2OYC3yCafhzX1bUBcqkWIxKe+bgAUP95socmBd6/rc0C1HWCvyHq1sGEl
         zr1EyuhAxSK4xCDcq3QFxDg9z+OJZ1HGS+GqgdxGaPtAYbDWa92Zlt30RnYcaHBismPN
         EkGH2UM/tkuDqmS4ajpuBqX3p8o7E8KcJp4fNlL5ozrnYSW4M4CoI7UBmiEbw/CEnS+T
         t8cf8UKRaRKg3wobNyj8um6D8lg0hUSuUteJVQeE6u6R+im7xUwnWNyRf4HS8vj8zbi5
         XlLj4zEwdugcLFOUU9Y9bfSgqFsAcNjmvySX4MxEFGDr4e5P8mjVJykFKl+Q6hKD59+0
         TUsg==
X-Forwarded-Encrypted: i=1; AL+hErGuT+zVK/Woc+KdwtAz3nFOjfuqLvlUrWnwWAnV4JmaCDa6A32EVDogP/FV9ybrJc74fg/XXzlE3g==@lists.linux.dev
X-Gm-Message-State: AB4q+uF/Ur1n/ad+lfOFxdb/a7jH5D5foYMakvipd2fGwSazzmjNAuEB
	OhJDVn4QK0FMB95sqacq5rAvM8qER3aPI8y5lfKS7xbOz/DwD6TDGPc4u6pCvt6xDwdUnmmfLTw
	ywdoWlY31oIQw1J5fA0oxyOlbHr6hjtWRw5SZX5JjnXgl29rmVmw0F0J+NV7T/qBf0UIZ5p2r/v
	I=
X-Gm-Gg: AZFdTZe/MbUNUwJKPSCL3vMIQqO3X/r/lrclZL7rT6UcoY4rHoRpLUSUd4xh0Tai4Tb
	wkNpQq7jg7V9zTEbVSRmYwL/urS6FT23zxDKkeOfLykwNSipzbO01Im8GiXFuulNLyN0YNsC5jM
	j4U+3CRKTSs9Om8Oz38qyhBal2gJxmWZFj25HGdpo7V1Gu7tkQWKAz3/ChS+JcrIchpFFFRmoTm
	2d45FK0zFYr5xCoJcL7We9YQrH/9gSoHKdt4y3EDXVa8k0piW2AkjA/TqoPN77R3MT43hy11cd9
	j85faKT1WeaW7ovUn0uiDeXJpUsmU659Ie/baX+aIg2ZUDmiYd47pUyprqWAW01IrrCDbTFUQI4
	p3oZVhjORyZdaDdJFpvACvgpdy9O1EQzxiqIQ8jK26t+diaabUSCvKEGbR8/24eOecVg2m8xi3z
	+TwhGAlV/PxvCNSOXJD4Ko
X-Received: by 2002:a05:690c:88:b0:8b7:f43a:cc59 with SMTP id 00721157ae682-8b8e336bff9mr16396607b3.24.1797774230143;
        Sun, 20 Dec 2026 05:43:50 -0800 (PST)
X-Received: by 2002:a05:690c:88:b0:8b7:f43a:cc59 with SMTP id 00721157ae682-8b8e336bff9mr16396457b3.24.1797774229408;
        Sun, 20 Dec 2026 05:43:49 -0800 (PST)
Received: from localhost ([120.244.9.47])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8fb6befadsm5274937b3.27.2026.12.20.05.43.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:43:48 -0800 (PST)
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
Subject: [PATCH 0/2] riscv: defconfig: build the ACLINT SSWI driver again
Date: Sun, 20 Dec 2026 08:42:06 -0500
Message-Id: <20261220-riscv-aclint-sswi-v1-0-74488c884a39@oss.qualcomm.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAC7bJ2sC/yXMQQqEMAxA0atI1hOwRQS9irioMdWIVGkcFcS7W
 2eWb/H/BcpRWKHOLoi8i8oSEswnAxpdGBilTwab29LYvMAoSjs6miVsqHoI+tIW3nTkKuchdWt
 kL+fv2bR/67ebmLZ3BPf9AAohSLB1AAAA
X-Change-ID: 20261204-riscv-aclint-sswi-f624f1bca9af
To: Thomas Gleixner <tglx@kernel.org>, Paul Walmsley <pjw@kernel.org>,
        Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
        Alexandre Ghiti <alex@ghiti.fr>, Chen Wang <chen.wang@linux.dev>,
        Inochi Amaoto <inochiama@gmail.com>, Conor Dooley <conor@kernel.org>,
        Junhui Liu <junhui.liu@pigmoral.tech>,
        Anup Patel <anup@brainfault.org>
Cc: Radu Rendec <radu@rendec.net>, Yixun Lan <dlan@kernel.org>,
        Troy Mitchell <troy.mitchell@linux.spacemit.com>,
        Guo Ren <guoren@kernel.org>,
        Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>,
        Kees Cook <kees@kernel.org>, linux-kernel@vger.kernel.org,
        linux-riscv@lists.infradead.org, sophgo@lists.linux.dev,
        spacemit@lists.linux.dev, Guodong Xu <guodong.xu@oss.qualcomm.com>
X-Mailer: b4 0.15.1
X-Developer-Signature: v=1; a=openpgp-sha256; l=2373;
 i=guodong.xu@oss.qualcomm.com; s=default; h=from:subject:message-id;
 bh=RH8IGhaS8UXqAACP65C80/pmJcnV7rqKu5c7j8946Ho=;
 b=owGbwMvMwCXWtEl1Z3CGpCDjabUkhmz1220svzY87f535dvdHfUOuvY/7S5xp8TP+Zi70fnnU
 7Hlc/XUOkpZGMS4GGTFFFkOH23J3vrKJ9r3OecPmDmsTCBDGLg4BWAi/5oZGSa8ihLf4e1pnrCw
 Q4Bf9o/Ob66Ay6XVsQJ+Ae97Z8z+F8zIcLZDstbrZOjyJ7+2yt6x4NxzrunblinH1+bl6h/bt6J
 CjgUA
X-Developer-Key: i=guodong.xu@oss.qualcomm.com; a=openpgp;
 fpr=90B1DC3DF0BD10FD1227BD6344F254AF42F143EE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX7UaBk/E9SzE7
 WnlR4EneKJKwxLkKYCHzfOkD6pOsOcuzcYWZjI4fqW3DfOlTMV/ieBZ5XeEJpxP3NbHipMu5hxn
 uGZKw/8GzExxLJYI9AJzCJrME/9Mza0=
X-Authority-Analysis: v=2.4 cv=c7Q+0h9l c=1 sm=1 tr=0 ts=6b27db97 cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=01pJWvGyTc15SrFvZ0EUTw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=gHkkM5gKTUV8O8rn7LoA:9 a=QEXdDO2ut3YA:10
 a=kA6IBgd4cpdPkAWqgNAz:22
X-Proofpoint-ORIG-GUID: tkYsUBqgkDmy23LArNyL5HKMT29_itqk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX+umNNHOZPF3l
 f/mIww5suoOZ5j1KmO5pq9lJfvGWDXVu853Xp7Nqk6KgbedalTbCIloKKifmxjedERODXkJVvU2
 14mAxu7KJRrY3e0OHkfXwKR2rot1KzKwAw3zG9/mh+e5xXBViAkwYCgJnfgph1z8Yxv/W4ViQaY
 +9cwXiV8bg8zj6umdzykg8YSRMw+Fbsgs4VtFkcUvb0eo3D2cBSfbb1/BiWtV2GzZxpoevBhUxW
 ORqal2+uKN4Jf3vplZhGQbuMftXbjDbjy2V+i+E2sep7k2OD5GTlGxEES0GMjbmfed8fV1BJS8g
 gmFem2azU0Qoq2GEiCI25tDmcPM2e7WYgWa5I9i8eTUPuH1YufIekJ9+npM7urAH3G5gW8PYCAY
 MBk/6C+e0N1IGqQtMFacM0APzKwYGkSHkoLyvvy5Hh2K4gNq/E/49RvOxAgV7gucW4LXNqQkadD
 EJy6jDr3xvgE9fAyOUA==
X-Proofpoint-GUID: tkYsUBqgkDmy23LArNyL5HKMT29_itqk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200040

The RISC-V defconfig has not built the ACLINT SSWI driver since v6.17.
Commit df0f030ee7e4 ("irqchip/thead-c900-aclint-sswi: Generalize
aclint-sswi driver and add MIPS P800 support") renamed the option from
THEAD_C900_ACLINT_SSWI to ACLINT_SSWI and kept the old name as a symbol
that selects the new one. The old symbol has no prompt, so Kconfig
discards its value from a config file, and the defconfig entry under
the old name has no effect.

This is the separate series I announced in the defconfig cleanup [1].

Patch 1 makes the old option name a transitional symbol, so that a
configuration with the old name carries over.
Patch 2 lists the option under its current name in the defconfig.

Three platforms have an ACLINT SSWI node in their device tree:

- Sophgo SG2044 and Anlogic DR1V90: today each IPI is an SBI call,
  which traps into the firmware. I don't think this is the expected
  behavior, as a trap into the firmware is less efficient than a write
  to the SSWI device. With this series the SSWI device provides the
  IPIs.

- SpacemiT K3: the IMSIC provides the IPIs, and [2] marks the SSWI node
  as reserved. With [2] the SSWI driver does not probe on K3, so this
  series has no effect on K3.

I have neither an SG2044 nor a DR1V90 board. Chen Wang, Inochi Amaoto,
Conor Dooley, Junhui Liu: could you boot a defconfig kernel with this
series on them? The boot log should have one of

  irq_aclint_sswi: providing IPIs using THEAD ACLINT SSWI  (SG2044)
  irq_aclint_sswi: providing IPIs using ACLINT SSWI        (DR1V90)

and no "riscv: providing IPIs using SBI IPI extension" line.

Based on riscv/for-next.

[1] https://lore.kernel.org/r/20261129-riscv-defconfig-cleanup-v1-0-a1499084d8bc@oss.qualcomm.com
[2] https://lore.kernel.org/r/20261220-k3-dts-sswi-disable-v2-1-cbae055bbde6@oss.qualcomm.com

Signed-off-by: Guodong Xu <guodong.xu@oss.qualcomm.com>
---
Guodong Xu (2):
      irqchip/aclint-sswi: Make the old Kconfig name a transitional symbol
      riscv: defconfig: enable ACLINT_SSWI

 arch/riscv/configs/defconfig | 2 +-
 drivers/irqchip/Kconfig      | 7 +++++--
 2 files changed, 6 insertions(+), 3 deletions(-)
---
base-commit: 5789f030ad976beaa78f5231fca6a6c0409853ea
change-id: 20261204-riscv-aclint-sswi-f624f1bca9af

Best regards,
--  
Guodong Xu <guodong.xu@oss.qualcomm.com>

