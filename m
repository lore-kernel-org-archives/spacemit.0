Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797347819;
	b=sWGAv5Li9t83aRVsU+b/hdPe8Ab1siHxhqFq+JA3mfWLxpKJgPUfA91kIdUfw5pvcJOt
	 FxSlQ3vrLVCQgPMz/YKUKKT5xyUqgXYAB4qoeFpjN/igXe/xQq8ShGuUpZY8eCzSvQj8W
	 D07Th9c9YLb3DOhJSD8Z69iqAH3/EMFEkpZinbyJL8wMGx3l4uiNeQ1spkxZ0z8IjJ22E
	 cikYhf0Cdi6juO8satE34mAbpPWkCMQgND97MlucwugBcbCBHRKt92kSJLeXFnMvbw486
	 QnjpQhxCeeujtEPuXM28/QgBiTuB+mOfmxQpTTBffnPr30ppaasGudnlVYLCOQdjUtw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347819;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+ZvZUqK0/92h9J+VJSKhkfMWJV1XV/d70UZ+ZLmM49k=;
	b=xt5L3r//u0Va6J8qDrbuIZ8VXgdxA4Q+DT8dpg+pZbBFjkrZRHxznIAPisIvSH9eQlPp
	 AX5UTPG9R6VzhmVabOfFG5qzBnNbrvdiMgzlurgAyBlPHT2B1XOa5noMA/3LjyGgNqp/J
	 1Tt7QEhnIdwPCeS/s/HP5Ep4VW4GGUqIl4bZctXE8b8RzciTHUSQPB27InFzsIIja59y+
	 Uy/mSmZh47PUcp0NWTa26T4VPn/iZdtCQyNfF+B7y7yM6QzLKjak1od01bPu6yBKC+nCc
	 7W3w3WT9XvxWpqmSS/vwRi0g6xc069BUxhS4t4/0QHHb3YDZEedmO/D0AaXwzv7lKQQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YNDKLEdk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bjTl3zWB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1978E606A321
	for <spacemit@lists.linux.dev>; Tue, 15 Dec 2026 15:16:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1978E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YNDKLEdk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bjTl3zWB
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFE3k4n2187629
	for <spacemit@lists.linux.dev>; Tue, 15 Dec 2026 15:16:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+ZvZUqK0/92h9J+VJSKhkfMWJV1XV/d70UZ+ZLmM49k=; b=YNDKLEdk84OYqXLu
	IeKWR6WvwLEnDd5RuuCVdd82co/NktLliCLVt8+X8jBVpZS/MXJBnVuCuty0MBbJ
	zKPr4Hbd5NRMKyXXPgb7tcZ65pT5vuAcdyGi/FHRAKCGlE4FnQNTaKdWsJJmU1bi
	Lcy7lCep2Ouy4bYXL/qewZSePJTt/fGAqt7zI5Aifyz7OJAhZKxiJzpGZQhi9PQM
	awtIBhHpXAzIY7ivAI8ywOgsyerjLNYZWnw2z2U3q73GtAPVjRH2BBdj2wbVqX2n
	AVWQgj8fAUhrQ9zHykYmljtzGJ0+X76KyOc68AOi2dqqj4csucRIVwgEBnvNRD1P
	NpbpuQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk6yy8aqh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <spacemit@lists.linux.dev>; Tue, 15 Dec 2026 15:16:57 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b55745994eso1074738a91.0
        for <spacemit@lists.linux.dev>; Tue, 15 Dec 2026 07:16:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797347816; cv=none;
        d=google.com; s=arc-20260327;
        b=ZtyC398sRp8JXuEldAaYGwZCtoBl/o5bvAT3JttYDWkfSuQvQ6f6fj6mBAPxLOc/dE
         G6GDqy5U0QbZ2bA47XRrzuk+36c/Ip7PdTXv21POfdJp5MeYFOeIJQcfXBWwCZ6D91Is
         gn5QxqOTKPlQavlKInyw9fVI7/Z6T4WfBcuNwM5HpoN/aBkam3Lg6hsOYmfDgpzDj4jV
         KewxjsG1VDsI6B/8RsTNX2MJKEh0vu1la/ANpCATlzSXdYECc+hGW8pl2Ne6IfGWFiWb
         p38qedYe6gLaFXKr4ZHLAlplK4jcmClTaU4U2Z3CSzS/pbGeNeGZ25Y7P0uSYAtI1Nku
         frtw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+ZvZUqK0/92h9J+VJSKhkfMWJV1XV/d70UZ+ZLmM49k=;
        fh=sqUp4qVT9qGCyaQhNsytGMvNelMkcnPgPEXfcB1Twxo=;
        b=oe+EHXasHXN+gWArHRf8vQX7AqlvEL7fmfo0CRG5BK6ykO/IWyOVDxWBF1iedFf25E
         IH744qx4foa5c+MYg7Dip2nksD7zQsbCgFqvqW7rLqH9z7n5IdRNN5XhCbuDlvoG4ekM
         Q6ajP+nLiNRs0AHvpCWVLbBAG6U5maqkf4Z4MrMUOOEPmBuD6r2Dj/HsvoRU2oiPeR8K
         o3jy6rdEwrO1VmMgqTIZyV07u8ICmnIjQ7dy/VshWXbfMZEhTgF9nDH7TIYeBiPmtH32
         SfHV+Z+zjS2ZcBraibfoRJRJWJcF4F7EYoTGl6BjYFHmSCdTJ4tAWiyczhYMDrP9qQBV
         xGmg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347816; x=1797952616; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+ZvZUqK0/92h9J+VJSKhkfMWJV1XV/d70UZ+ZLmM49k=;
        b=bjTl3zWB7pXweW4ReYIdfZ9+9oEQf726iqFGIy+D25dQ2qdA2uFP+16tm+8JbHipx+
         Jl80uetErTnqOpgzo2xsrOM2Rh1z1ZS6a0/TASUVNTVwAp/rIRoM08kbBaqxFXz/1Lko
         mbfL+KgYYJvdXX8v9XNL0wB7wS1U7jYl2ffxDEVK1hTp6MoRLUZoIrT9zmkkhEc//6+l
         SN96MYv8fCT45iOLDER6bFyKZ6ca/vCrL/jNXzf+jpxk3KBmcIDHRpRa1snfHfTQL03y
         AN/GxKOW7GO0WWTaaMIidcq4RFYaMrEG0yO7dwddfkeZFmopEmNN7LBZzefi6mT2f8Fk
         lbGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347816; x=1797952616;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+ZvZUqK0/92h9J+VJSKhkfMWJV1XV/d70UZ+ZLmM49k=;
        b=uqto6y/xK/6nqs1p8lIdvyFvi0ZyPxLWAGLK3ucE6oJrCEj7hNdb81RX5KeDENdQTS
         r/ZClpkYFYns+0ERWVJ4oGslWC56LsIDtg3jJXllgsxs6sfNKgRkq+nGEQPrmPHTqamb
         N8ashDXPytFSHXYcAwXGNqCzzzqF72m7MsFwYUBobvUxItACad60c04oTYkJ49EK/33T
         1Sz0eSTl507snbdU/gKacEoZmmguowMt2s07Py1/aG18ao4ramTcaizYopu6VFglE8+e
         3abbLZJWWqyStT2ZIwxA4v0Z9Z7WRdjsqUzKhP9KqqsmEzyzfUiqb7SmVlWxNOBBbLtN
         WCOg==
X-Forwarded-Encrypted: i=1; AL+hErFwpWlHM47sgaEsP4/7pDrpln/VZrzTQh/9CdIz8TmJHTXLeSMHJGFMDqT+mWFQP+Uqij2FHGg+2w==@lists.linux.dev
X-Gm-Message-State: AB4q+uEZ68d89ZYQKNi8tFo0x2Irw/C3BwT5tRvAGuYblsElQdw/JrpM
	AVyuFOcA4Bof072tp8GKsYx2ezFYxRErd/y5GmckF/ox3KtSlssrP7EVjpotg4wU6gSK5MwWYkq
	Cp8VKISrW+WIft/t+TlB4qI/gUSGcKOsg5t1JuEZtnP10TvZsouASwX7mA4+EKRWZzdBXCbsW/g
	3NvHJgarcAhoHO+TJ1SyURV4oKVsQHyj1pcPmK
X-Gm-Gg: AZFdTZfrzn+WSA4/Sw2PwjOdKlbNexS+2YGq9SFxxinBeW3HCRn52X/AqU+0YkCrtZG
	Rm4FapDa3Cx6LHYTKag+uDpJGl3ZBUU3UoSKJ2WLNyPGQHEkB0bvU1sQpPaOZLTH4dsVkR6yanJ
	+e2bUSPK/jHaTY83Ns0pMAM51UA/NjSRNM4Tth2f7DgFrcQ8v2P4WFnO7TFD6MFnaDUB0Y
X-Received: by 2002:a17:90b:1c8a:b0:3ab:55de:e089 with SMTP id 98e67ed59e1d1-3b9319c7b52mr2003959a91.40.1797347816238;
        Tue, 15 Dec 2026 07:16:56 -0800 (PST)
X-Received: by 2002:a17:90b:1c8a:b0:3ab:55de:e089 with SMTP id
 98e67ed59e1d1-3b9319c7b52mr2003926a91.40.1797347815716; Tue, 15 Dec 2026
 07:16:55 -0800 (PST)
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261201-07-k3-sdhci-fix-v2-0-6645f4fe6eb1@kernel.org> <20261214232106-GKB253862@kernel.org>
In-Reply-To: <20261214232106-GKB253862@kernel.org>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:16:43 +0100
X-Gm-Features: Aa3M54rCvfgq4LL1HA2TFyVcJ4jUAJvIppJoxv8q_Du77-mXiSUJH0UiaCbDMoA
Message-ID: <CAPx+jO-snUguH6bU9d539UrTeZcD8W_BY3QwM-YXFzni2UN_Qw@mail.gmail.com>
Subject: Re: [PATCH RESEND v2 0/8] mmc: spacemit: Improve clock and tuning logic
To: Yixun Lan <dlan@kernel.org>
Cc: Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>,
        Long Wan <long.wan@linux.spacemit.com>,
        Troy Mitchell <troy.mitchell@linux.spacemit.com>,
        Hung-Chun Tseng <alan.tseng.cs@gmail.com>,
        Iker Pedrosa <ikerpedrosam@gmail.com>,
        Anand Moon <linux.amoon@gmail.com>,
        Trevor Gamblin <tgamblin@baylibre.com>,
        Vincent Legoll <legoll@online.fr>, linux-mmc@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
        spacemit@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=JJWuIMKb c=1 sm=1 tr=0 ts=6b2159e9 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=bC-a23v3AAAA:8 a=VwQbUJbxAAAA:8
 a=VLD3hoUBdOMVDrc5KCoA:9 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: PQaroKa_rRJWLRUBgOGddFnW7A0pKYxi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX+wmN5s0aSIF7
 eX6fc+pLz2AXiRTJCloH7YOz+SPEo12dShK8cpDeEe//H1J50LFPA2myrFAU6sCM3pvMSwdspTr
 U3AXWY5sFsRp4VfFZG9dpv6nYQHX02lUm3t3ZwcDHlHuINOalPh3i1wRTgZfvM+n73suxKLr8mp
 0Hr285MKgz0mUtubIXOsMM6CnbQn+MB50DgE5njUA4CLY/3zIsTEy4MwkvUrfCbrL2LUs1DuOve
 rqsGEg/mxuDocr9/tsVR/rdIVgNoj98xtmQsASUjbeHG0XY6HFZDCIe78VZgznALpB+kpas1bEp
 2PJWN8zXmEi2ajMFaLomqlIjYjr27DCl4vrHhOWt1G5azNoRIAnXfqDzVOVMQDh4AvqCJ11YmMI
 9uR2knu6vD68dYntcKMENv7bwJF1DaGCYs9mj8ryF+28EvZiuPY1hlfn+rAeI8zVNozYmjKNyye
 AmMI74rKA+l4tSfkyRQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfXwNtw05lxB9MU
 Em0khLVZPGDUtm+vBwnYJxHH+4qoplyLhsUu5C8uLR0RYhWEgab+4yiSqtnd+tOSuaK1qRUAHDq
 qxZrigAcCmjEUSiQHlAZVeDuf0EiRXg=
X-Proofpoint-GUID: PQaroKa_rRJWLRUBgOGddFnW7A0pKYxi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 bulkscore=0 clxscore=1015 impostorscore=0
 suspectscore=0 phishscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150060

On Tue, Dec 15, 2026 at 12:21=E2=80=AFAM Yixun Lan <dlan@kernel.org> wrote:
>
> Hi Ulf Hansson,
>
> On 10:54 Tue 01 Dec     , Yixun Lan wrote:
> > This series includes some bug fixes and improvement to
> > SpacemiT SDHCI driver, which relate to pinctrl, PHY,
> > clock, tuning logic. Most of them are quite independent,
> > but put them together here for people to easy review.
> >
>
> Could you also take patch 1, 2 for v7.5 cycle? They are quite
> independent and should be really safe to merge.

Patch 1->2 applied for next, thanks!

Kind regards
Uffe


>
> Due to I was unable to find enough time to iterate and test,
> so probably will respin other patches later..
>
> > Reason for the RESEND:
> >  Rebasing on top of "Introduce tx delay DT property" [1],
> > it would make sashiko bot fail to apply [8/8], so decouple
> > the dependency and resend base on tag v7.4-rc1.
> >
> >
> > Link: https://patch.msgid.link/20261125-07-k3-sdhci-dts-v2-0-a069659ba0=
25@kernel.org [1]
> > Signed-off-by: Yixun Lan <dlan@kernel.org>
> > ---
> > Changes in v2:
> > - Fix clock defer probe error
> > - Fix pinctrl state check
> > - Add macro for tx_tuning window limit
> > - Link to v1: https://patch.msgid.link/20260902-07-k3-sdhci-fix-v1-0-b1=
5c5d0f64fd@kernel.org
> >
> > ---
> > Long Wan (6):
> >       mmc: sdhci-of-k1: No pinctrl state switching
> >       mmc: sdhci-of-k1: Improve power control
> >       mmc: sdhci-of-k1: Configure PHY mode
> >       mmc: sdhci-of-k1: Use finest delay granularity for RX tuning
> >       mmc: sdhci-of-k1: Improve RX tuning window
> >       mmc: sdhci-of-k1: Implement SD clock gating for voltage switch
> >
> > Yixun Lan (2):
> >       mmc: sdhci-of-k1: Handle clock probe deferral
> >       mmc: sdhci-of-k1: Drop duplicated voltage settings
> >
> >  drivers/mmc/host/sdhci-of-k1.c | 84 +++++++++++++++++++++++++++++++++-=
--------
> >  1 file changed, 66 insertions(+), 18 deletions(-)
>
> --
> Yixun Lan (dlan)
