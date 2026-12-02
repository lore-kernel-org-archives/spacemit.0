Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796227800;
	b=q32r/N++L7TBzrKT23f6xpeF4YUkG/wQPxifE5v80G/oA/0KXrFKyZh6eK6N3EvOCLQO
	 mqxaD3MRAiNZO9v8/cgRLT1lCHyUZ0opXPW/3OcetgxopZnpAzbTFRXLREKVAHFdkY5Oq
	 qEEnJARAzZusZ+fT1oyIE43TS6PEFzRmCVz30xPh81l+95fXXrqyQaICCnNFZIeOBfq8V
	 2+7xEglNxouvT8FDMAKFapaRc01thH2/dsq4WuDaiv+QMIJn8l1SfbSwac15aYnCwOU1q
	 h5mtH8J6GnNTBdip0CqtyEamnH0jmqrSYppAbrlDd9y9Vy3sJow8wD0YxFvHXpr084A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796227800;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1AGv1lmgPc6hmaHq/ZW0A2yRYR7QckGBtBZIjf+rkPo=;
	b=vSkKXQDzys3exwuou4AaD6TpNUZiR4gu41ZbJjpnZyCLO8Eah8WBhEr8ZU4sZpK7LwH3
	 PLWHDsNDHUq0bA49XTHkBODed3n5IVQcj2RequP8xjnWyWzRLJEIPTVAFhnGnVt1vPiTj
	 tV6DNAg86+b0EGbC2ENsjNBoxwgwpn77C7oXDdjoS7B4l6bomuoHnsCyjOp0T5LVW1D0x
	 Z3ueNuPyh6o4bvjHwjNOGJksro0Ce5IwY8jKtMaqZFne6dnILEQx9EXZHZu+dKJ3ZWJEb
	 Q7BvWjXrTfaI3J0Xt7OhT6gFB1T/ZY7m9gRaYUj8ElJo2fzmT9b2H4cqAwcwY6Wifdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NWD1rVv6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aR14Nags;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D8A0606A329
	for <spacemit@lists.linux.dev>; Wed,  2 Dec 2026 16:09:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D8A0606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NWD1rVv6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aR14Nags
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQMsY418679
	for <spacemit@lists.linux.dev>; Wed, 2 Dec 2026 16:09:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1AGv1lmgPc6hmaHq/ZW0A2yRYR7QckGBtBZIjf+rkPo=; b=NWD1rVv6P/oRBUyV
	cTKe4t+awjHDsPxRdwAIrxUs6OoBVpnMAvtGVHvhPXuXB0Lctyk7RmNpAU0VCC7A
	MkGd22U9tqAxIm/ccnWTW6l/Ls7B5CVOmfpghf9SRjiTfIZK6fMF0Ja1Dypjdrw0
	w7ICTWDGbbLZn9KL8vxJaR/tydReEJ12B/BMcaYEKZ9A3DRfbRHv8F64IOE8mIy2
	8gvTDzFfYV1gm4/5efWF4DaQEk2M1PUrubGERwIWNYNhPSYlJxXv5CjZ7hTFLmvJ
	dS6c/8h509EKjz+phN9kkRfucna7pyLbgO/ifQ8oh15Zi51agASAak7qMN0Vv/Yk
	vLNMhg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj5a17px-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <spacemit@lists.linux.dev>; Wed, 02 Dec 2026 16:09:58 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b41b099809so11371053a91.1
        for <spacemit@lists.linux.dev>; Wed, 02 Dec 2026 08:09:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796227797; cv=none;
        d=google.com; s=arc-20260327;
        b=U6qLDhyxmTtyRcc6Rt+SdFC20E5wXPcaejcUuaNh86sMm9zx08b0QMlMW+X7tTX2vw
         dcip7rlEtImzQTfMFb2fC4nQ1101eMx/Y5+bYbot4fruEu80b0KCu34VPyKg6+lxixgp
         0vxGcAYs+ofJpF0pvM6ebgWnfrqG0e633HwghO52bgT8jBPXsDjVOhTOiaw/gRmpr5Kd
         yqystQz69teJQwjtDthOTI/AvblTBedHNsLXli0CONV+wICqyVqlJUmUHQPAGQshj4+S
         mYCiFC6ooAL+9oQj+riLlA2SXpgksNrm1bMwKgK4Kl943lVYu4kZDdYWTxacnljMQYsx
         rBbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1AGv1lmgPc6hmaHq/ZW0A2yRYR7QckGBtBZIjf+rkPo=;
        fh=EWSNHrAxs22Xf7Ykv3RF2Z+4XNVfyaA+YX95H1id+Og=;
        b=Ya384bLYqbognB78sUo2Zpi0thYlxfYeonroK6UbTKMrorO/VUCCJ1ad2ozuIWbIaD
         p/sieHcvgQbARwMl5HDTSzVKfj+He6FdOluFHr8iWMN85gbEW5D+uSaXtDi5ga+oWoKk
         0rjF8dMjNQawdiICVZ+xxeQ2keu6h2BW92IqRx9+cCiE/W4IWuITq5aRw/U9K9TjduHR
         z/47llh0ptrl+Z7Ij5q7tekTYv+OCMGD9HfY719B7Tp1qFNciMmM2mXW1vyYyyoUpT4+
         oOyIhDwPIwW2tn2fusWdWLn3xwA10/X1snDAnvSKh1SeyEdS88F/6tjgPbGI668F4bG6
         sNuQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796227797; x=1796832597; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1AGv1lmgPc6hmaHq/ZW0A2yRYR7QckGBtBZIjf+rkPo=;
        b=aR14NagstoSXR8RO3aN2L0wPt75oLPo2O9jwK6kB96J+4ALOTkUIsc1fIfuQZqVthp
         Zxrbp7Au/kCSY2VZYy/aJpjJJLK3s5xUZSqWstjzRh9DdTqxbL2JKfMi+xVR/CWyik33
         G2SIdIFH7Hd2+gm7Hz0ZK4b+tnIWijiOjZ4cNcMmlS85TIJEBs2wGlWtFFt31ERtFE8s
         Odh9ypJYL7R+dTH9euGiaaJ0n98vHloDsmrDl0oVth49dUx7HFKrapW/3G3hxP0BS5ZE
         PCf4CvWyxIyZG2tc3ur8AR7LBK2c5L58XMMsatcV9jrA/34zKSRNeK/Eh+95v7VYOCef
         XoTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796227797; x=1796832597;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1AGv1lmgPc6hmaHq/ZW0A2yRYR7QckGBtBZIjf+rkPo=;
        b=lY/2yNCQYK0sZ/GPL5iTpqZxFCiSRp3FDoddZu9B2wRZyYcFrb51DpGCR7Yv09s8/C
         OPu/BQ5A8MN+dvjamD3x8STXsFL/iGyZweEcfJkAcnQP8THZQMGoQ2YW4PsenKPHgV/Q
         BNLGqO0BWAQNGy1RPvjJsFkEaM+Ea1+pDSlRiTKO+Hw6ifK0vJqUdMPse1BZdoCkPUrs
         3QteJnnF+pkYRH1MBVGY98ZQTHFpgt8vIFQX+pdYFhPyPRFpGWVvv4/hN4HGo+9s5C8I
         yAL9CRnYpdz1tX6jfPKF3gucdIu/qOWdWsQRb3isNquJWbs7NpLxq7AZVj+4Ys3nj0V2
         kxlg==
X-Forwarded-Encrypted: i=1; AL+hErGUcOkZOS6F5PujEfD8fXD7w3YroHKuuycetwEMSVArOhE5NdkyOrQTXH1lhY/ss8UllLa4kV4jpA==@lists.linux.dev
X-Gm-Message-State: APuU4Z8BQYzKEopuuTUeyC3KearWAbesUqA7xwodIfjtSKFdSz58oHOw
	JIRcbUlw6pjQ36k97vTZGsLzm5U8/HfxPThRjscJIgrtjEpTeUWM+i/ZGCAfhpxgUXaBkqI/gNm
	0HIA7Y7DugP1QMQ24hhXf0j0aEJvJ7HNs47AVTTWG6fjGIakqs6gotkUZ3JFxz0yT2X+e5zOSPX
	P4QEZ5dkLX/SRUbRjTdGl2zrzbU5dCIwzegnQd
X-Gm-Gg: AZFdTZfsMfkjWzP03HBAopC7v9q+sICMNZBvaXjEGUaaYRCkSoIrT2fj1FgVVX3kaL/
	9PlRBZhZ1v+vTmBmqt43HNP+ART2B0FOenfKhmpeDPyLchH174f8XdmFp/iYJWy0sLJfw385Rj2
	C6/MinzEur0dDIN8Etv5c1GsODnbHLQXxgqqEESujWvEud7ZDzwv7jrQzPqg==
X-Received: by 2002:a17:90b:3890:b0:3aa:548f:eb77 with SMTP id 98e67ed59e1d1-3b41c97deecmr42090809a91.56.1796227796563;
        Wed, 02 Dec 2026 08:09:56 -0800 (PST)
X-Received: by 2002:a17:90b:3890:b0:3aa:548f:eb77 with SMTP id
 98e67ed59e1d1-3b41c97deecmr42090776a91.56.1796227796018; Wed, 02 Dec 2026
 08:09:56 -0800 (PST)
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261112-01-pm-device-link-v1-1-8932e0862378@kernel.org>
In-Reply-To: <20261112-01-pm-device-link-v1-1-8932e0862378@kernel.org>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 17:09:44 +0100
X-Gm-Features: Aa3M54oBfUBoCNNPLQeGg1KuuUd7YdYJwSaY76LMikL641nMoorFyhq0I3yihsg
Message-ID: <CAPx+jO9+5r-1Qes+euXM+vJY8MhT0dMhw-vYj=Z59KONjj0f2Q@mail.gmail.com>
Subject: Re: [PATCH] pmdomain: core: connect consumer with supplier via device link
To: Yixun Lan <dlan@kernel.org>
Cc: Ulf Hansson <ulfh@kernel.org>, Paul Walmsley <pjw@kernel.org>,
        Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
        Alexandre Ghiti <alex@ghiti.fr>,
        Troy Mitchell <troy.mitchell@linux.spacemit.com>,
        Icenowy Zheng <uwu@icenowy.me>, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
        spacemit@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: egugc7GTS1AXGbvwfP_EGA2NMyd1mGRX
X-Authority-Analysis: v=2.4 cv=TYYDJhQh c=1 sm=1 tr=0 ts=6b1042d6 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=bC-a23v3AAAA:8 a=VwQbUJbxAAAA:8
 a=nlZyq_OYU-uaVmQewFEA:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2NCBTYWx0ZWRfXyKLV366SFQcP
 NopRbex1XSKvVGr7/vpDKMPBlH25OXdAi9amFCl6w1vf0SXs9q1GeARVpz3atDyc1e/nAw3MeOX
 I+BVk2Uz2WE2/uw8yAoDXMBH20sRzTr+sZCpDsGstdJGe9fiE/nhUENp0nl/+Z51CxAU4+LEPV7
 Ne7zSXyiCWLTcywCLtohAypVSFnWI8PkU4VaYBLExvNUqnlMelMCOcYMQREiMS2z/LJbs9H79AC
 NGMhOs7gIfAlV//mYZaIxI2wYn6EELNcwvy1x0OpSm+9+sllnUnX5Q7mChT71qJHES6icwxcWbD
 MjTG8WnkrGXkG3ysfEOaSdO7O/o6M2sL1PnTySC4XVLRidTOEYjxkEeqM6eR9ZYFuFcyJhPRwr/
 wbpfdE8vErFN+3HqAIIt+b8lICYMjDrpsgbEBh/mAP6m4Av5nQ6nqF1db9DkPfT5jb+p6rF/BpJ
 8FacdD89fALYvia9HbQ==
X-Proofpoint-GUID: egugc7GTS1AXGbvwfP_EGA2NMyd1mGRX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2NCBTYWx0ZWRfXzHpClAFicLMy
 Yl5UxHfSZyP+xApz0VMl23ASlpUTubLk39gSrm49SunvydMIMJZvTy9w439rWl4JdAb/yvJDQXE
 mZrala0m5JB6fGxf5LGAh8VBzoTe7mU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 adultscore=0 malwarescore=0
 phishscore=0 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020064

On Thu, Nov 12, 2026 at 8:45=E2=80=AFAM Yixun Lan <dlan@kernel.org> wrote:
>
> Connect downstream Power Domain consumer with the supplier through
> the device link API, So when the pmdomain driver is unloaded or unbinded,
> the consumer can be automatically notified and purged gracefully.
>
> Signed-off-by: Yixun Lan <dlan@kernel.org>

Okay, it seems like there are some use cases that justify us to
continue with this patch.

However, there is a problem with the code, see below.

> ---
> The power domain drivers under pmdomain subystem suffer fom
> the problem that unable to notify the downstream consumer with
> module unload or unlink event, left with stale sysfs interface.
>  Curently, the solution is a) use builtin_platform_driver() API
> to disable the module unloading b) adding suppress_bind_attrs flag
> to disable the unlink interface, which prevent it from being
> triggered from user space.
>
> Take spacemit K3 platform [1] for example, without this patch,
> Removing spacemit_pm_domains module will trigger a failure to
> remove power domain, access pm_genpd_summary will result an
> kernel oops, See detail log below
>
> domain                          status          children        performan=
ce
>     /device                         runtime status                  manag=
ed by
> -------------------------------------------------------------------------=
-----
> lcd1                            on                              0
>     cac88000.dp                     unsupported                 0        =
   SW
> lcd0                            off-0                           0
> audio                           on                              0
> gpu                             on                              0
>     cac00000.gpu                    active                      0        =
   SW
> vpu                             off-0                           0
>
> gpu  lcd1  pm_genpd_summary
>
> (gpu and lcd1 isn't clean up)
>
> [  181.353671] spacemit_pm_domains spacemit_ccu.k3-apmu-pmdomain.3: faile=
d to remove domain gpu: -16 - state may be inconsistent
> [  181.353889] PM: genpd_remove: unable to remove lcd1
> [  181.353896] spacemit_pm_domains spacemit_ccu.k3-apmu-pmdomain.3: faile=
d to remove domain lcd1: -16 - state may be inconsistent
>
> [  206.228045] CPU: 5 UID: 0 PID: 2560 Comm: cat Not tainted 7.3.0-rc12 #=
81 PREEMPTLAZY
> [  206.238002] Hardware name: SpacemiT K3 Pico-ITX (DT)
> [  206.243027] epc : summary_show+0xaa/0x308
> [  206.247081]  ra : summary_show+0x264/0x308
> [  206.251224] epc : ffffffff809f50fa ra : ffffffff809f52b4 sp : ffffffc6=
01273a80
> [  206.258542]  gp : ffffffff82333b98 tp : ffffffd601d5ec80 t0 : ffffffff=
80026b38
> [  206.265859]  t1 : ffffffd6092d3cb0 t2 : ffffffff81601810 s0 : ffffffc6=
01273b10
> [  206.273177]  s1 : ffffffd601b92470 a0 : ffffffd601b92588 a1 : 00000000=
0000000a
> [  206.280494]  a2 : ffffffd609ae8000 a3 : 0000000000000000 a4 : ffffffd6=
01d5ec80
> [  206.287811]  a5 : 0000000000000000 a6 : ffffffffffffe000 a7 : 00000000=
00000000
> [  206.295128]  s2 : ffffffd6092d3cb0 s3 : ffffffd601b92470 s4 : ffffffd6=
01b94040
> [  206.302447]  s5 : 0000000000000000 s6 : 0000000000000003 s7 : ffffffff=
8221e3a8
> [  206.309764]  s8 : 0000000000000001 s9 : ffffffff8172b8c8 s10: 00000000=
00000004
> [  206.317082]  s11: 0000000000000000 t3 : 000000000000017a t4 : 00000000=
00000002
> [  206.324399]  t5 : 0000000000000000 t6 : ffffffd609ae7178 ssp : 0000000=
000000000
> [  206.331804] status: 0000000200000120 badaddr: 0000000000000010 cause: =
000000000000000d
> [  206.339829] [<ffffffff809f50fa>] summary_show+0xaa/0x308
> [  206.345206] [<ffffffff804b67f8>] seq_read_iter+0xe0/0x390
> [  206.350671] [<ffffffff804b6b86>] seq_read+0xde/0x158
> [  206.355697] [<ffffffff8063dee4>] full_proxy_read+0x54/0x88
> [  206.361250] [<ffffffff8047a03e>] vfs_read+0xae/0x380
> [  206.366275] [<ffffffff8047adc2>] ksys_read+0x6a/0xf0
> [  206.371301] [<ffffffff8047ae68>] __riscv_sys_read+0x20/0x30
> [  206.376944] [<ffffffff8101fa6a>] do_trap_ecall_u+0x19a/0x518
> [  206.382674] [<ffffffff81033acc>] handle_exception+0x16c/0x178
> [  206.388503] Code: 0a13 c00a 4c05 4b0d 3783 540a 3823 f804 3423 f804 (6=
b9c) 8552
> [  206.396050] ---[ end trace 0000000000000000 ]---
> Segmentation fault         cat /sys/kernel/debug/pm_genpd/pm_genpd_summar=
y
>
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> With this patch applied, either unload the module or trigger an
> unbind operation, the downstream gpu, lcd1 will exit gracefully
>
> or
>
> domain                          status          children        performan=
ce
>     /device                         runtime status                  manag=
ed by
> -------------------------------------------------------------------------=
-----
>
> Link: https://patch.msgid.link/20261108-04-k3-pm-support-v3-0-b9dc0857039=
b@kernel.org [1]
> ---
>  drivers/pmdomain/core.c | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/drivers/pmdomain/core.c b/drivers/pmdomain/core.c
> index 964e44c2f78f..870fc8083bca 100644
> --- a/drivers/pmdomain/core.c
> +++ b/drivers/pmdomain/core.c
> @@ -3543,6 +3543,8 @@ static int __genpd_dev_pm_attach(struct device *dev=
, struct device *base_dev,
>                 return -EPROBE_DEFER;
>         }
>
> +       device_link_add(dev, &pd->dev, DL_FLAG_AUTOREMOVE_CONSUMER);

To properly track the consumer, we need to use base_dev instead of
dev, as dev may be the virtual device that is created when attaching
by genpd_dev_pm_attach_by_id().

> +
>         return 1;
>
>  err:
>
> ---
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> change-id: 20261112-01-pm-device-link-9fdd0fe59a49
>
> Best regards,
> --
> Yixun Lan <dlan@kernel.org>
>

Other than the above, this looks good to me!

Kind regards
Uffe
