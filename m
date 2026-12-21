Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865723;
	b=4MZjuN1QAxCVGZOIDh20ZuSVq1Aaz/h1t8kFN0IYIRcmSnPooowHj4Hf6DA4T557g2ai
	 naN8ZmJ4fXqTSg2GzTH/XM+97/oGz2H4hDjk6xKgfCxZy3XxI4T568Oe6U5rM4p/6eupU
	 ceNIO6K0znMHRGIoatjlxVkg0xxcPKqJ3TbT7jVUPCa6T0pfwdPmsK0Aw/xORHxq8rWVC
	 JDCrhoyq6RvWBNM0Aze3PW87VX6RgzpheZeelo7fAsPVCD7V+DpSLdP7F/IGPXFFmOl+a
	 FLlxkWQ48fQQ1pqmmXM5j3kZYFp5WLdZ1M4wKuvUymGh8IvpI9XSIijvnjdeteQMfjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865723;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XKUbOE73kgkmqec93NkzlKGQ07FFkwj9HpssUDeTM9s=;
	b=2zTvnEGGC9JY/FSeJZIwt+2g8nDMKoD6+qbARU8OoDUtrWzLPzDHZN5vcPh7idaG83jm
	 cS8NF9z4Gk0cu0kTfgfixmH5IrDugmdQFpNdbmgUeYMbRlIR4BDmf0prrDT027H8zCIni
	 Ojmp/ivUAwiTwFM7ryIJGOJjT33xuEpk1PxxsSGSlKLlR2Liic5pq8lbEWdfWOKhIQ/pp
	 e/K1zZGWXjY8F0u2XsQ4J/UUeXeuBS69JMmy2MCjv2nAeA8vD0BzRuAZ4U+56vhPHyMg4
	 NQR2VJJ1KY9zXvV4ofiZRcpq39C9KhH4qdOtx/7gYzn+U+wLS6abvzKg/snA+QFDcyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gbS5ePRK;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31F8F606A334
	for <spacemit@lists.linux.dev>; Mon, 21 Dec 2026 15:08:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31F8F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gbS5ePRK
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce1b9b956ecso2258437a12.2
        for <spacemit@lists.linux.dev>; Mon, 21 Dec 2026 07:08:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797865721; x=1798470521; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XKUbOE73kgkmqec93NkzlKGQ07FFkwj9HpssUDeTM9s=;
        b=gbS5ePRKmkvlZPZJkDkNIsZhu/HqZQSDDJU1VHWSzv9r1/Ka9oJ8bjfvgBw7wlg9JM
         fMOaLuWr2mu0U4G9s+fQybTBSs5k2en8v9DY8mTqZZuX4GnYJYRTMSYHL3kMRF03s2T4
         2kz4/mRdolie+OUZ4FuYH7WJ6hpgeM+1iBmQUyzZLg1IeYJXZukBMFkrI2D3xau5eXy+
         rJR40Ac/km8F58DDf5GtKoAYzUQvCoFQuCHYWvMp4CJnizOC7J1sq55oEVOV7KhE6iBi
         ivx96HsQyC0mfUD2uyngZfD1cawHJfXfqvV4rEBuG7wrALkeugPfhBk2eQTl9Nj/apsl
         Cc3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797865721; x=1798470521;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XKUbOE73kgkmqec93NkzlKGQ07FFkwj9HpssUDeTM9s=;
        b=v9dhIj053CnmVd6pnEv5ESILWRUqBZoYImMztdTsTK/Tt7JGtPSgllcd+ccdczSKBF
         pfxcvPw05szPuaY/AC8qOJiiwVO84E/vKuhE9b4URC14+1d5eiY+oV3pRgiBqlzGfdx2
         /waaqqt2RYRYjkEuvdl2tG7pWSmPQLc3FOcumwgSgfFWYv1d/XqMLML4mwn+iQ6bqXTO
         nRGWTfVbFa7wOVNr18TSo1mAAkl4bxlzxhnnaPYjnezo1dXOv4jMQq4jAya9AJPl/OZq
         erkOKN0PFBDrUxqLaolbLrrxtOex7SqgLnlcJHnzO1SqJX22tuJdAuBQZq7HsKvRzShe
         9RmQ==
X-Forwarded-Encrypted: i=1; AL+hErEld3/bUZKuyfGbtouDeDEdcVM7mCmzTdHVZzCcteRmyGvJbW18hkVYsL5fPGcHPbaLiuV7/8vzJw==@lists.linux.dev
X-Gm-Message-State: AB4q+uEgRimbBz1HIynQQ+nNtnpXL3Lqn8RYhtIXcpFBI50TTx6bOQRR
	h58gNfP1kyMvnmNZz9Ce0DApwyi/AgXqh9HRdSPTXGwA68FNjYH3dl83
X-Gm-Gg: AZFdTZcU/K/GtuEMowmidJxTPsUCxEkkRp3acGZQPW1OWgiYMF6Zf9cHvWnTg2k5tHP
	d0K8oSvXl6GkOhbT6I9KKaoCup5lwPR63mSqkYn/4F+B2yNLMQ7X1EGzca+dOebJPDXhVYyal22
	B4BtCc1R2JqF8ZWWsspr2wzUtZzuB8aTDkq9cBzTIgGC9ieEJVtV0djP3u1EvT35a8f88ZlA2Rc
	68CVP0YsyP0rKug6CEtJ3OX+83Kz2/DntyeSdtJ45e+vG7ni125ahhf6wYz02LwpLGhyn/R+tHo
	mCNM3CU2KU8vTeTeO6YVzsvZpL4mMXVtBwAX5PI9Eb3AcUiR9GkLZFnNJAZGCnB4LtlDHqGJT7z
	H7NKTB8KV7T1nBTQqK7i1J20i6fX7wy8CgsoRq+j10uBTJA2ERHvyR/IUxw4aDpfcHQ8mudUIaG
	Jpneq5qjC7CSGqwwnMUieTWgqzBpgS+LEXi8WXOZQhjoAC0wg9qohD571WmoVgkj4RjCYae3Gke
	gOlfw5oTcgbfiO35X5FWErsB7OV3B25GobTNtfC/ANHAcsx51zJrQ7e/fAnWMXuW0fM7sT0Wyha
	TmFsn8XGTlnA3FLETmVBskGrvlPcI72YCjZKsIR24ePhbSVZ6Rv6X3ATspjSplXY5noDk6gso7e
	0uaU=
X-Received: by 2002:a17:90b:390b:b0:3bb:75cb:c5e7 with SMTP id 98e67ed59e1d1-3bb75cbc6aamr3102537a91.44.1797865720936;
        Mon, 21 Dec 2026 07:08:40 -0800 (PST)
Received: from localhost ([2.27.148.108])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98db32f32sm8504691a91.2.2026.12.21.07.08.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:08:40 -0800 (PST)
From: Han Gao <rabenda.cn@gmail.com>
To: Guodong Xu <guodong.xu@oss.qualcomm.com>
Cc: Han Gao <rabenda.cn@gmail.com>,
	Yixun Lan <dlan@kernel.org>,
	Junhui Liu <junhui.liu@pigmoral.tech>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Anup Patel <anup@brainfault.org>,
	Inochi Amaoto <inochiama@gmail.com>,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Guodong Xu <guodong.xu@linux.dev>
Subject: Re: [PATCH v2] riscv: dts: spacemit: k3: Mark the ACLINT SSWI and MSWI nodes as reserved
Date: Mon, 21 Dec 2026 23:08:33 +0800
Message-ID: <20261221150835.1678794-1-rabenda.cn@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261220-k3-dts-sswi-disable-v2-1-cbae055bbde6@oss.qualcomm.com>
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

On Sun, 20 Dec 2026 07:22:16 -0500 Guodong Xu <guodong.xu@oss.qualcomm.com> wrote:

> The K3 has two IPI devices in each of S-mode and M-mode: the IMSIC, and
> the ACLINT SSWI or MSWI [1].
> 
> In S-mode the kernel uses the one whose node comes first in k3.dtsi.
> Today that is the IMSIC, and with the SSWI driver built in
> (CONFIG_ACLINT_SSWI=y) the SSWI probe fails on each boot:
> 
> [    0.000000] riscv-imsic: interrupt-controller@e0400000: providing IPIs using interrupt 1
> [    0.000000] irq_aclint_sswi: unable to create muxed IPIs
> [    0.000000] OF: of_irq_init: Failed to init /soc/interrupt-controller@f181c000 ((____ptrval____)), parent (____ptrval____)
> 
> With the two nodes swapped the IMSIC fails to initialize instead, and
> the devices behind it get no interrupt.
> 
> The IMSIC is the IPI device of the ratified AIA specification; the
> ACLINT SSWI specification was never ratified [2].
> 
> In M-mode the firmware uses the IMSIC: U-Boot sets the mimsic and
> maplic nodes to "okay" for OpenSBI [3], and with both the IMSIC and the
> MSWI enabled OpenSBI reports [4]:
> 
>   Platform IPI Device         : aia-imsic
> 
> Mark the SSWI and MSWI nodes as reserved, so that the IMSIC is the IPI
> device in both modes. The MTIMER node is not changed.

Out of curiosity, why can't OpenSBI handle this dynamically via FDT fixup by
marking it as reserved?

> 
> Suggested-by: Yixun Lan <dlan@kernel.org>
> Link: https://lore.kernel.org/r/20260918-k3-aclint-v3-6-cf4fd4050e14@pigmoral.tech [1]
> Link: https://lore.kernel.org/r/CAAhSdy3Rmhhv5uzOzCT_B3EzQiXgV1FejZQbc5sLpwwFOXd5cg@mail.gmail.com [2]
> Link: https://patch.msgid.link/20261116102653.36927-2-e@freeshell.de [3]
> Link: https://lore.kernel.org/r/DNIWWR161JUA.3ERM361S3S0A8@pigmoral.tech [4]
> Signed-off-by: Guodong Xu <guodong.xu@oss.qualcomm.com>
> ---
> Anup gave the same advice on Inochi's RFC for a priority among the IPI
> devices [5]: for IMSIC based IPIs, disable the ACLINT SSWI node.
> 
> The MSWI part is not tested on my boards: they run the vendor firmware,
> which has its own device tree. It relies on Junhui's test [4].
> 
> [5] https://lore.kernel.org/r/CAAhSdy3LxD2-yuvRfbuRxyZdYLQe74PjDi5yDqLpLMdFFq2-KA@mail.gmail.com
> ---
> Changes in v2:
> - Drop the RFC tag.
> - Use status = "reserved" and add a comment (Yixun).
> - Mark aclint_mswi as reserved too (Yixun, Junhui).
> - Commit message: updated to state that the node order decides which
>   device provides the IPIs. In v1 I mentioned an access fault with
>   irqchip.riscv_imsic_noipi, but it came from the vendor firmware and
>   is gone since v4.0.7 (Junhui).
> - Link to v1: https://patch.msgid.link/20261204-k3-dts-sswi-disable-v1-1-a852d915128f@oss.qualcomm.com
> ---
>  arch/riscv/boot/dts/spacemit/k3.dtsi | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/arch/riscv/boot/dts/spacemit/k3.dtsi b/arch/riscv/boot/dts/spacemit/k3.dtsi
> index e89d2cc5ca8cc..93e10c15a6cba 100644
> --- a/arch/riscv/boot/dts/spacemit/k3.dtsi
> +++ b/arch/riscv/boot/dts/spacemit/k3.dtsi
> @@ -1474,6 +1474,8 @@ aclint_mswi: interrupt-controller@f1810000 {
>  					      <&cpu2_intc 3>, <&cpu3_intc 3>,
>  					      <&cpu4_intc 3>, <&cpu5_intc 3>,
>  					      <&cpu6_intc 3>, <&cpu7_intc 3>;
> +			/* Not used: the M-mode IMSIC provides the IPIs */
> +			status = "reserved";
>  		};
>  
>  		aclint_mtimer: timer@f1814000 {
> @@ -1495,6 +1497,8 @@ aclint_sswi: interrupt-controller@f181c000 {
>  					      <&cpu2_intc 1>, <&cpu3_intc 1>,
>  					      <&cpu4_intc 1>, <&cpu5_intc 1>,
>  					      <&cpu6_intc 1>, <&cpu7_intc 1>;
> +			/* Not used: the IMSIC provides the IPIs */
> +			status = "reserved";
>  		};
>  	};
>  };
> 
> ---
> base-commit: 9606889b9da76bfb92eb711088e0b26902b72bdf
> change-id: 20261204-k3-dts-sswi-disable-ee9df877e306
> 
> Best regards,
> --  
> Guodong Xu <guodong.xu@oss.qualcomm.com>
> 
> 
> _______________________________________________
> linux-riscv mailing list
> linux-riscv@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-riscv
> 

Sent using hkml (https://github.com/sjp38/hackermail)
