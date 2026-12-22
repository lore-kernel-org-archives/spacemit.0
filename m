Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934155;
	b=Z8rOETmqAM6X3rJ4irTYZKbTI1oFbOSph8AQcXd2CP0drxuDoXSWgz9q9Y2xrBAhWQnP
	 7RX2hsRQoL7yHH2k6vfyLRBH105yob5o8BRXhdj4LbplvP2x8Ph6jhC2rpLOWLQyuQFmC
	 57ehyWXmbnaUWHQLLFK0MOEFKGVvWSrIOCplLHosNoAZxhveyrruObXIltpGufzB+Cfvr
	 b1de7z4TP1yOhJ0VqAhn/QUpyomI/FmfSucUNec1kpLutkvZM24aNPn7nyaWV3/o9YQdI
	 UFWcyJobQlxDfbGcEUBxSPLZE+dxVpPeOJtloexoyLfbhoeIKJ8ZuPPoKvh+Fbtp86A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rdZI3xYzL02E4KSeqskT0C8iDUJafHtv8BC6IW7adsE=;
	b=uF+ZZAJueStTgDraZqY1GuGCRGdtFARDjfyUX6/gtR2Q6oCQ/MyvHQ/RqOdNEsW4axVv
	 u+VeN3Q2XNHZ0KpqadRydMIpnsL7xlbnh9EFoopjin4n7hgr36Lt1/VhwVEFnLnwtuII1
	 UnFuQwapqCdqXXsejHhY02zNzOt2Al3m4O3d66JgD5+5+YXxvPXcLgMTXsD2cHjhEeeVs
	 5gObrfFVtKo6Net5Y36z8TqyT1fWw2Y8gHfUBpwDs2JNFIZZKq7rjR12a+zfPS+1XWUlj
	 5TjxK3Tfaa9E0cwAU0hFzk5RyPiGvROjNr44yYif1+K2yNTzPrwow0WBCIXJJv5dXJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EwT+XlXB;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E8AE606A334
	for <spacemit@lists.linux.dev>; Tue, 22 Dec 2026 10:09:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E8AE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EwT+XlXB
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8f242854902so515749b3a.1
        for <spacemit@lists.linux.dev>; Tue, 22 Dec 2026 02:09:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797934154; x=1798538954; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rdZI3xYzL02E4KSeqskT0C8iDUJafHtv8BC6IW7adsE=;
        b=EwT+XlXBPabBlroG6DeOVCd5aoUcAPzBLGk9uw/gFc1l3zCSpzTtUbmIsMxjpEI5i7
         JrJt+Sl8CLWaZk6OtSi0fjp3TAl8+N5jLli9vrfOR68A8UKkP+pRErVneNWKo/7ezRZq
         Aq2y/YLKua/COFN5Zi42Td8RqJKka7nTgqO3wP0ALUPA9OPk2vqzZ5rrM3dkZvOK8tQE
         iiy9R9QgnWg7jqdDLHsRnA6rMxAYgFvmh0SxEll2hDgU4sD8vfDPyQstpWhUsanrk06U
         fJQ9n3h6mqcw+eApzkST2FhBEMARDMdV+WSxtCXH/Vrp5zBriyg8pkC9MQ0nPekxlNMJ
         1kUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797934154; x=1798538954;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rdZI3xYzL02E4KSeqskT0C8iDUJafHtv8BC6IW7adsE=;
        b=m3R1lDUI7hecdtl3fIv22o+x09mksAOn0WD/yUtfkLSAKXMBN8hEysQHS0696C04EG
         fLJ3DlEA8mgckikpslUXBFQGoNGHdhjUee7Z2I8cg/Wg6NzlDCZAlKJNU8nQ11oIQeDl
         +TzjrlAmzDVvfc99hbnOi1fV0L7BCJ/VWRLp6T1dzSZl7hvtQOWaoUogoMlQS67yHhZ6
         IOl0ClfGApa8GIHsXPWqK4ZckzkHTjlSrk2aU7XxAFYSD9keWVrDMlg1fUEEvv0AH0hS
         l+kdQpxaq6iAZcMSa3Y9VIwZ+TXjkuwRC9P8RzyJLZPN6R41jibxzP8uNarrWHm0gaO1
         4sow==
X-Forwarded-Encrypted: i=1; AL+hErGML4Z+WmwJK377v0hqhZHIczTEscUKYIvEz1S0tzjBBt1WpUlW5vlqnwklU1Nux2FUdjOEVowczw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGfz+taYYRT928Aw5UgrBQgBqqK9N9u/9Y4nPa2mOQjdIE/KJoJ
	eAd8tv1gO4dD2V0slEGgwZL+anoEr5f2EdohEv+qZJmAFYTyV63InP1F
X-Gm-Gg: AZFdTZdjK+Z7FnDoqu2PL9ywMC2nho844r0Md9NZKJCqIPxZTlzTLKluIltJGgEu4+g
	X5FHsk1IMHLjmJrFAoBkm1BtEN981cSExthCQT28da84KzpXSITPb8gkYK10AV+rZvvWCcOX8IO
	l5uK3m8LXdjI2PW45HmUobpubjENAxcEVKLEvrd563lIak8aoRylBrUem1HA5T0xwIc/r9EDxy+
	ADGPsrjE3Riw19gOiArZx1mbX7hBQJ8tFgnKQcq+w+SwyDp6KF7+y1qk7224Z8OYQXrP+wo/2Ls
	EsaRaGaTpO+AWVHGDqsOL97xamX0G3PNWxJRBPEv3fIl8lISu2oIJ3V3YFo9NNS4x2+5ibn1iOe
	TYamz0EwM7RX0lgUjMZR2eThdpLodxXlK3fFDoZ6tmuOC3PqMh3vA45+2xkrOqbFru5kHalGIDN
	ay+IXjRtgeJ2fhDV7UdAf45f1TDxQX2pi9Yz2VjuKnky6t55y/iCEbvaj+q7gxYuzmyzAzO1hPs
	u8QWSaJkPuHSC3eLJ8doTGRv17Kfdg7SW6dJGQn+YWdv5QcZS+50i35EbJEuDp8V2Rrppbw2j0j
	f++8m7bufbPHeCGcQJj0DLQ2ClNXjM6quCauuqzyxRdPHp9wag94xUvUJWSapMjKd6fQ+Br9D0S
	pN6s=
X-Received: by 2002:a05:6a00:4654:b0:8d8:35fe:f54 with SMTP id d2e1a72fcca58-8f274d7997cmr1607705b3a.32.1797934153320;
        Tue, 22 Dec 2026 02:09:13 -0800 (PST)
Received: from localhost ([2.27.148.108])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626801bsm7951244b3a.31.2026.12.22.02.09.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:09:12 -0800 (PST)
From: Han Gao <rabenda.cn@gmail.com>
To: Han Gao <rabenda.cn@gmail.com>
Cc: "Junhui Liu" <junhui.liu@pigmoral.tech>,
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
Date: Tue, 22 Dec 2026 18:09:05 +0800
Message-ID: <20261222100907.4023978-1-rabenda.cn@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222100347.4022361-1-rabenda.cn@gmail.com>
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

On Tue, 22 Dec 2026 18:03:53 +0800 Han Gao <rabenda.cn@gmail.com> wrote:

> Hi, Junhui
> 
> On Tue, 22 Dec 2026 16:51:46 +0800 "Junhui Liu" <junhui.liu@pigmoral.tech> wrote:
> 
> > Hi Han,
> > 
> > On Mon Dec 21, 2026 at 11:08 PM CST, Han Gao wrote:
> > > On Sun, 20 Dec 2026 07:22:16 -0500 Guodong Xu <guodong.xu@oss.qualcomm.com> wrote:
> > >
> > >> The K3 has two IPI devices in each of S-mode and M-mode: the IMSIC, and
> > >> the ACLINT SSWI or MSWI [1].
> > >> 
> > >> In S-mode the kernel uses the one whose node comes first in k3.dtsi.
> > >> Today that is the IMSIC, and with the SSWI driver built in
> > >> (CONFIG_ACLINT_SSWI=y) the SSWI probe fails on each boot:
> > >> 
> > >> [    0.000000] riscv-imsic: interrupt-controller@e0400000: providing IPIs using interrupt 1
> > >> [    0.000000] irq_aclint_sswi: unable to create muxed IPIs
> > >> [    0.000000] OF: of_irq_init: Failed to init /soc/interrupt-controller@f181c000 ((____ptrval____)), parent (____ptrval____)
> > >> 
> > >> With the two nodes swapped the IMSIC fails to initialize instead, and
> > >> the devices behind it get no interrupt.
> > >> 
> > >> The IMSIC is the IPI device of the ratified AIA specification; the
> > >> ACLINT SSWI specification was never ratified [2].
> > >> 
> > >> In M-mode the firmware uses the IMSIC: U-Boot sets the mimsic and
> > >> maplic nodes to "okay" for OpenSBI [3], and with both the IMSIC and the
> > >> MSWI enabled OpenSBI reports [4]:
> > >> 
> > >>   Platform IPI Device         : aia-imsic
> > >> 
> > >> Mark the SSWI and MSWI nodes as reserved, so that the IMSIC is the IPI
> > >> device in both modes. The MTIMER node is not changed.
> > >
> > > Out of curiosity, why can't OpenSBI handle this dynamically via FDT fixup by
> > > marking it as reserved?
> > 
> > I've not checked the OpenSBI code yet, but even if OpenSBI does this, users
> > may provide a separate FDT for the kernel rather than reuse the one passed
> > by OpenSBI. And U-Boot may not apply the same fixup to the kernel's FDT.
> 
> When this DT is passed to OpenSBI, what action should OpenSBI take?
> Should it simply ignore the "reserved" ?

My point is that OpenSBI should be the one to decide this, as whether it is
accessible to S-mode can only be determined by OpenSBI at runtime.

> 
> Thanks,
> Han
> 
> > 
> > Best regards,
> > Junhui Liu
> > 
> > >
> > >> 
> > >> Suggested-by: Yixun Lan <dlan@kernel.org>
> > >> Link: https://lore.kernel.org/r/20260918-k3-aclint-v3-6-cf4fd4050e14@pigmoral.tech [1]
> > >> Link: https://lore.kernel.org/r/CAAhSdy3Rmhhv5uzOzCT_B3EzQiXgV1FejZQbc5sLpwwFOXd5cg@mail.gmail.com [2]
> > >> Link: https://patch.msgid.link/20261116102653.36927-2-e@freeshell.de [3]
> > >> Link: https://lore.kernel.org/r/DNIWWR161JUA.3ERM361S3S0A8@pigmoral.tech [4]
> > >> Signed-off-by: Guodong Xu <guodong.xu@oss.qualcomm.com>
> > >> ---
> > >> Anup gave the same advice on Inochi's RFC for a priority among the IPI
> > >> devices [5]: for IMSIC based IPIs, disable the ACLINT SSWI node.
> > >> 
> > >> The MSWI part is not tested on my boards: they run the vendor firmware,
> > >> which has its own device tree. It relies on Junhui's test [4].
> > >> 
> > >> [5] https://lore.kernel.org/r/CAAhSdy3LxD2-yuvRfbuRxyZdYLQe74PjDi5yDqLpLMdFFq2-KA@mail.gmail.com
> > >> ---
> > >> Changes in v2:
> > >> - Drop the RFC tag.
> > >> - Use status = "reserved" and add a comment (Yixun).
> > >> - Mark aclint_mswi as reserved too (Yixun, Junhui).
> > >> - Commit message: updated to state that the node order decides which
> > >>   device provides the IPIs. In v1 I mentioned an access fault with
> > >>   irqchip.riscv_imsic_noipi, but it came from the vendor firmware and
> > >>   is gone since v4.0.7 (Junhui).
> > >> - Link to v1: https://patch.msgid.link/20261204-k3-dts-sswi-disable-v1-1-a852d915128f@oss.qualcomm.com
> > >> ---
> > >>  arch/riscv/boot/dts/spacemit/k3.dtsi | 4 ++++
> > >>  1 file changed, 4 insertions(+)
> > >> 
> > >> diff --git a/arch/riscv/boot/dts/spacemit/k3.dtsi b/arch/riscv/boot/dts/spacemit/k3.dtsi
> > >> index e89d2cc5ca8cc..93e10c15a6cba 100644
> > >> --- a/arch/riscv/boot/dts/spacemit/k3.dtsi
> > >> +++ b/arch/riscv/boot/dts/spacemit/k3.dtsi
> > >> @@ -1474,6 +1474,8 @@ aclint_mswi: interrupt-controller@f1810000 {
> > >>  					      <&cpu2_intc 3>, <&cpu3_intc 3>,
> > >>  					      <&cpu4_intc 3>, <&cpu5_intc 3>,
> > >>  					      <&cpu6_intc 3>, <&cpu7_intc 3>;
> > >> +			/* Not used: the M-mode IMSIC provides the IPIs */
> > >> +			status = "reserved";
> > >>  		};
> > >>  
> > >>  		aclint_mtimer: timer@f1814000 {
> > >> @@ -1495,6 +1497,8 @@ aclint_sswi: interrupt-controller@f181c000 {
> > >>  					      <&cpu2_intc 1>, <&cpu3_intc 1>,
> > >>  					      <&cpu4_intc 1>, <&cpu5_intc 1>,
> > >>  					      <&cpu6_intc 1>, <&cpu7_intc 1>;
> > >> +			/* Not used: the IMSIC provides the IPIs */
> > >> +			status = "reserved";
> > >>  		};
> > >>  	};
> > >>  };
> > >> 
> > >> ---
> > >> base-commit: 9606889b9da76bfb92eb711088e0b26902b72bdf
> > >> change-id: 20261204-k3-dts-sswi-disable-ee9df877e306
> > >> 
> > >> Best regards,
> > >> --  
> > >> Guodong Xu <guodong.xu@oss.qualcomm.com>
> > >> 
> > >> 
> > >> _______________________________________________
> > >> linux-riscv mailing list
> > >> linux-riscv@lists.infradead.org
> > >> http://lists.infradead.org/mailman/listinfo/linux-riscv
> > >> 
> > >
> > > Sent using hkml (https://github.com/sjp38/hackermail)
> > 
> > 
> > _______________________________________________
> > linux-riscv mailing list
> > linux-riscv@lists.infradead.org
> > http://lists.infradead.org/mailman/listinfo/linux-riscv
> > 
> 
> Sent using hkml (https://github.com/sjp38/hackermail)
> 

Sent using hkml (https://github.com/sjp38/hackermail)
