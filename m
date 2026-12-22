Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797933834;
	b=2cUjt8h3yE2/5GE3EUr2HNK3KuoT0yVaRiXYi6lQWCsOC7byEDI+quqiZgG21e04QRwD
	 7L1ozfmHy4oZavV7vYz2HgcBiaZ+UCqd3MDJbziBIJMcr5IaMekX8GRqutSt/mmce80za
	 hVpDE9Oc1UOHJSp2C/px5bjOi8iRfR3LKbnhOGEpEYB63n534HJGnHQFlvtNLPa2vUaPO
	 2ebLIaDhNZDbTRkobZDJnsunAaOsbBnEO5I6T0tFiskDWNWHylpcNI+ZEZ7uRHTEPE6In
	 LeWWPLWy9V2u2i2lN1U/hZPbGkqne0jo4hClJSMgUtCFiQg5nNs9JpHHKhNK6j8r0eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797933834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Zl4lzEzjNPBG5r6z4qcWu3HMt1AtVDFCakLA0yoafVs=;
	b=lukwXuOiRtqvq8vWzKUrqfHCmMP0qnu57FRGsocnDSX85Kh6bYhmxqGN60Vwh3tK1ieD
	 KrxkgTGtLfS0xCcqMtgKB1m48104D+MLmItgzg4Xs0Id48oIfXycqKju21GdgIwLGhWw2
	 D47eSRmST7uvfD9EYyO0koXBCU78Vy12w+T7aa4QusffH7hdgvxjIZGWA1Xf1Y+EqJ7zk
	 xYJaQj0rYUGcQNN0IAFLMnCuMGpSfTn67mHryWDsr4PvrqMhoREJTJFcMRMv2bT233aTm
	 FHKEzSnNbC3Eq70yF2zDm30GCm6nJXA58MpF2WINa/JKbPcUwCd8N136BRfoStPoacw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BnntqEUn;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8A11606A31A
	for <spacemit@lists.linux.dev>; Tue, 22 Dec 2026 10:03:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8A11606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BnntqEUn
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8f22cb83019so341122b3a.0
        for <spacemit@lists.linux.dev>; Tue, 22 Dec 2026 02:03:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797933833; x=1798538633; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zl4lzEzjNPBG5r6z4qcWu3HMt1AtVDFCakLA0yoafVs=;
        b=BnntqEUnoubvvFg43QSktjLuTLR0wayvNn7UC5pqA3mMapKg/BIJ2YnnLV+3mNlVEX
         bwWeJh7QwBq6gQWaxKOIzSNmOxh8PFAHaZ8+wR54KSxH0hq3OBlWls3r6yR0tD9w5888
         LKO1YNi7yWG1D4WhtgqmLcaqtXLnfIxmUjgla2+NyGaC7MarWok5QI4DHnmhDQWJVx/R
         EPP/pgIyy69ldPR6sSJ5E3Ydnd9FKdUNHjYUF4YVeriGkjwdrO4E1o8Otd3NJmo7xuvN
         ccSkh2iX9PGjBy6OJzK/W5yWajcCo3zwrxcob1Wxx7CY+Qj+VydJJ7rtUtpJOV9BpIay
         dRxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797933833; x=1798538633;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zl4lzEzjNPBG5r6z4qcWu3HMt1AtVDFCakLA0yoafVs=;
        b=ivlM6gl7bp2H081b3AICcns9X93J14gEelZ6xzkGWohsDmGsZZY+Vl2M3467azqCo0
         YQBVG2tE+XrIJ24SACwVW3KkcjDEsCucxZrZFElUoU6WFNXcpAexn8ooMOF4zOT1puzK
         yJBqRIR2RYcBVdf19guciaAh+31rdTecfuSWZF+XwD5JFQSPvr6qyUJko5pw1PApMGGA
         juzJHH4m8+J70um+VymBGudwflLaIzWGORxXgIAzV/4XoX7lBV0xqD/D7dMusxgfMwUW
         /Zf54bwjyPpCZkEUB6R9yLLNO/6QYa1Vr2llS0WGB3O+7nAdvQflTP5uHWA8Qmhu2YY7
         lJDg==
X-Forwarded-Encrypted: i=1; AL+hErG6dWvhOkH280gXpx6DnTXD8/hlr6CFSp1fUVtlaWu2S3ptVBKgWEYJ2KXkhiyJ/IhAz86oUAUo/Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uEFqL457e8bv0gGwM6WRjZ+XQrjE+o2o3BlUraxStyvKQaty+81
	q3+Kw1Exmp94a41nXLWq9ZVU7fW0jcHAiSBUh4oCjR7ouH34W8fpUpdj
X-Gm-Gg: AZFdTZeX+fxV0ud4eADpACY5mm4b8ISgpSfdblaKRs4XyJCq9oWxNFJvX3fQgQY1i4M
	G0OXHtGxu/608uScA+djcstTwuT/YLJI+bMGG4HOl3lPG4m82fTeL3PvY+5SDVkTdnkAMkhTI3t
	CQTBGMmrIRwZvgBlaAmgRElWqj+janW099z6Q4342/2yWcU8sb36MkP5peH/xzfvxKWjMk7A1JG
	vRVKFVL+hnE+k0DPslKW1dV++KwPbjyiaD98q3MJrVkYXfPcBpu1uMC/bTbZudWRPTsnj2+6Tzi
	bzehTPSbRum4PyvnilkTCYSPY37UkRuunz2p1Ubmc9Z+NtbApVgZPN6kliQE2FvipM9yP4WwCfa
	h6x6rD9nGQ91pG/mdVBXn/C8NiQc5kBuuHJvPQdrBCPOFL5B0hraiOoWUqh+0KjXHPpxvpfpQ5X
	BpUC1eXvA9hECZPBDakcOeL2zPwJuhfIcUqtc4kVdLD1Xu/mO46P24xvLBB1/94z10EAsKhBA0z
	AXOj0P73gnOXd+koy3XV7tC6POiz/+BXuCzwrsP9a2j91LbT7ANqMrVWMMAMDxl1erjnb4n9HVO
	qThTp/YDa4g+gKVMAemOSCwNotys1T+b0wwn5l86TeMA9ooIgOCqdbF68HuFvAkEBwzYH1wxrpQ
	GFfc=
X-Received: by 2002:a05:6a00:4c12:b0:8dd:856:c8a5 with SMTP id d2e1a72fcca58-8f274dadf1emr1216721b3a.47.1797933832570;
        Tue, 22 Dec 2026 02:03:52 -0800 (PST)
Received: from localhost ([2.27.148.108])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b276sm7907374b3a.20.2026.12.22.02.03.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:03:52 -0800 (PST)
From: Han Gao <rabenda.cn@gmail.com>
To: "Junhui Liu" <junhui.liu@pigmoral.tech>
Cc: Han Gao <rabenda.cn@gmail.com>,
	"Guodong Xu" <guodong.xu@oss.qualcomm.com>,
	"Yixun Lan" <dlan@kernel.org>,
	"Rob Herring" <robh@kernel.org>,
	"Krzysztof Kozlowski" <krzk+dt@kernel.org>,
	"Conor Dooley" <conor+dt@kernel.org>,
	"Paul Walmsley" <pjw@kernel.org>,
	"Palmer Dabbelt" <palmer@dabbelt.com>,
	"Albert Ou" <aou@eecs.berkeley.edu>,
	"Troy Mitchell" <troy.mitchell@linux.spacemit.com>,
	"Alexandre Ghiti" <alex@ghiti.fr>,
	"Anup Patel" <anup@brainfault.org>,
	"Inochi Amaoto" <inochiama@gmail.com>,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	"Guodong Xu" <guodong.xu@linux.dev>
Subject: Re: [PATCH v2] riscv: dts: spacemit: k3: Mark the ACLINT SSWI and MSWI nodes as reserved
Date: Tue, 22 Dec 2026 18:03:45 +0800
Message-ID: <20261222100347.4022361-1-rabenda.cn@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <DNR4TGXE1NZ7.WR72U65FO9I4@pigmoral.tech>
References: 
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

Hi, Junhui

On Tue, 22 Dec 2026 16:51:46 +0800 "Junhui Liu" <junhui.liu@pigmoral.tech> wrote:

> Hi Han,
> 
> On Mon Dec 21, 2026 at 11:08 PM CST, Han Gao wrote:
> > On Sun, 20 Dec 2026 07:22:16 -0500 Guodong Xu <guodong.xu@oss.qualcomm.com> wrote:
> >
> >> The K3 has two IPI devices in each of S-mode and M-mode: the IMSIC, and
> >> the ACLINT SSWI or MSWI [1].
> >> 
> >> In S-mode the kernel uses the one whose node comes first in k3.dtsi.
> >> Today that is the IMSIC, and with the SSWI driver built in
> >> (CONFIG_ACLINT_SSWI=y) the SSWI probe fails on each boot:
> >> 
> >> [    0.000000] riscv-imsic: interrupt-controller@e0400000: providing IPIs using interrupt 1
> >> [    0.000000] irq_aclint_sswi: unable to create muxed IPIs
> >> [    0.000000] OF: of_irq_init: Failed to init /soc/interrupt-controller@f181c000 ((____ptrval____)), parent (____ptrval____)
> >> 
> >> With the two nodes swapped the IMSIC fails to initialize instead, and
> >> the devices behind it get no interrupt.
> >> 
> >> The IMSIC is the IPI device of the ratified AIA specification; the
> >> ACLINT SSWI specification was never ratified [2].
> >> 
> >> In M-mode the firmware uses the IMSIC: U-Boot sets the mimsic and
> >> maplic nodes to "okay" for OpenSBI [3], and with both the IMSIC and the
> >> MSWI enabled OpenSBI reports [4]:
> >> 
> >>   Platform IPI Device         : aia-imsic
> >> 
> >> Mark the SSWI and MSWI nodes as reserved, so that the IMSIC is the IPI
> >> device in both modes. The MTIMER node is not changed.
> >
> > Out of curiosity, why can't OpenSBI handle this dynamically via FDT fixup by
> > marking it as reserved?
> 
> I've not checked the OpenSBI code yet, but even if OpenSBI does this, users
> may provide a separate FDT for the kernel rather than reuse the one passed
> by OpenSBI. And U-Boot may not apply the same fixup to the kernel's FDT.

When this DT is passed to OpenSBI, what action should OpenSBI take?
Should it simply ignore the "reserved" ?

Thanks,
Han

> 
> Best regards,
> Junhui Liu
> 
> >
> >> 
> >> Suggested-by: Yixun Lan <dlan@kernel.org>
> >> Link: https://lore.kernel.org/r/20260918-k3-aclint-v3-6-cf4fd4050e14@pigmoral.tech [1]
> >> Link: https://lore.kernel.org/r/CAAhSdy3Rmhhv5uzOzCT_B3EzQiXgV1FejZQbc5sLpwwFOXd5cg@mail.gmail.com [2]
> >> Link: https://patch.msgid.link/20261116102653.36927-2-e@freeshell.de [3]
> >> Link: https://lore.kernel.org/r/DNIWWR161JUA.3ERM361S3S0A8@pigmoral.tech [4]
> >> Signed-off-by: Guodong Xu <guodong.xu@oss.qualcomm.com>
> >> ---
> >> Anup gave the same advice on Inochi's RFC for a priority among the IPI
> >> devices [5]: for IMSIC based IPIs, disable the ACLINT SSWI node.
> >> 
> >> The MSWI part is not tested on my boards: they run the vendor firmware,
> >> which has its own device tree. It relies on Junhui's test [4].
> >> 
> >> [5] https://lore.kernel.org/r/CAAhSdy3LxD2-yuvRfbuRxyZdYLQe74PjDi5yDqLpLMdFFq2-KA@mail.gmail.com
> >> ---
> >> Changes in v2:
> >> - Drop the RFC tag.
> >> - Use status = "reserved" and add a comment (Yixun).
> >> - Mark aclint_mswi as reserved too (Yixun, Junhui).
> >> - Commit message: updated to state that the node order decides which
> >>   device provides the IPIs. In v1 I mentioned an access fault with
> >>   irqchip.riscv_imsic_noipi, but it came from the vendor firmware and
> >>   is gone since v4.0.7 (Junhui).
> >> - Link to v1: https://patch.msgid.link/20261204-k3-dts-sswi-disable-v1-1-a852d915128f@oss.qualcomm.com
> >> ---
> >>  arch/riscv/boot/dts/spacemit/k3.dtsi | 4 ++++
> >>  1 file changed, 4 insertions(+)
> >> 
> >> diff --git a/arch/riscv/boot/dts/spacemit/k3.dtsi b/arch/riscv/boot/dts/spacemit/k3.dtsi
> >> index e89d2cc5ca8cc..93e10c15a6cba 100644
> >> --- a/arch/riscv/boot/dts/spacemit/k3.dtsi
> >> +++ b/arch/riscv/boot/dts/spacemit/k3.dtsi
> >> @@ -1474,6 +1474,8 @@ aclint_mswi: interrupt-controller@f1810000 {
> >>  					      <&cpu2_intc 3>, <&cpu3_intc 3>,
> >>  					      <&cpu4_intc 3>, <&cpu5_intc 3>,
> >>  					      <&cpu6_intc 3>, <&cpu7_intc 3>;
> >> +			/* Not used: the M-mode IMSIC provides the IPIs */
> >> +			status = "reserved";
> >>  		};
> >>  
> >>  		aclint_mtimer: timer@f1814000 {
> >> @@ -1495,6 +1497,8 @@ aclint_sswi: interrupt-controller@f181c000 {
> >>  					      <&cpu2_intc 1>, <&cpu3_intc 1>,
> >>  					      <&cpu4_intc 1>, <&cpu5_intc 1>,
> >>  					      <&cpu6_intc 1>, <&cpu7_intc 1>;
> >> +			/* Not used: the IMSIC provides the IPIs */
> >> +			status = "reserved";
> >>  		};
> >>  	};
> >>  };
> >> 
> >> ---
> >> base-commit: 9606889b9da76bfb92eb711088e0b26902b72bdf
> >> change-id: 20261204-k3-dts-sswi-disable-ee9df877e306
> >> 
> >> Best regards,
> >> --  
> >> Guodong Xu <guodong.xu@oss.qualcomm.com>
> >> 
> >> 
> >> _______________________________________________
> >> linux-riscv mailing list
> >> linux-riscv@lists.infradead.org
> >> http://lists.infradead.org/mailman/listinfo/linux-riscv
> >> 
> >
> > Sent using hkml (https://github.com/sjp38/hackermail)
> 
> 
> _______________________________________________
> linux-riscv mailing list
> linux-riscv@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-riscv
> 

Sent using hkml (https://github.com/sjp38/hackermail)
