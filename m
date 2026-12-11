Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797001336;
	b=g7v8cWWG/fDCUh1krhaAdFv40vQl2KWkuCMuBjWIDuxQ7ybRLXZWVAK400CB1Q2Mn0Rl
	 mInQDVR+5UPdVb4LtX61f3OIdBbe4l8m8TN0lbSVaKpJNoX1pqwz6TuAH7xpB//3mVm12
	 Cgy/kMEaYffAoTlO8mYD7/+TMj2w1dljHIgS4YiTKqTgLe6eOQfsd6LRmz3ebtdhhuUbR
	 sNmyPRLT7vZjYYi36tu7FIeJN36zMZHCeBs1RaQPbJxGgxUV0JTANoUAHon9mLzxpAgXb
	 h649e8mJOU0FKXEjob3sRH3UxrAmyGdQ8KbfGqxFxU4wFbIBbA4i2w3+XL5xJ4/3bdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001336;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=T1xRquBuSMa9AhvNCUAOic6xKZuimdvG2Emdq4Dpess=;
	b=VhvsQDW7g2wrjcLXKQ7RcINFnICMHFrBPE/e1IdoEa6TzDBruAz+6NxsIfeYkXRtTWNE
	 N6wmnyp8trnkhMF6PQvX+szwOICt8ej7qrJFvmTxUTiTPVk1LRELuwLSDax7LT+CVkEos
	 B4iQB8pXEDVn7HxR7uybJ1TOZPhwt6bSHkfXbCsHxZ2YI7wpOdlpuRUCQhoS8QyGFRZLr
	 TeW6+zHAVoqjlTwn4aEFHeGiDXdZYm+e6r99r3GZtFv1oaIft7yTs1a8Xn2RtWC16T90L
	 Iu+rf5Gy+jOfvkt8jzwvyIJGueheOyMvwQnfqh9iBXn3GniXI26etG9jz2wVFl7Dzxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S4s06WEi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A228TVJp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF6B2606A32D
	for <spacemit@lists.linux.dev>; Fri, 11 Dec 2026 15:02:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF6B2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S4s06WEi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A228TVJp
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvHQa946314
	for <spacemit@lists.linux.dev>; Fri, 11 Dec 2026 15:02:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	T1xRquBuSMa9AhvNCUAOic6xKZuimdvG2Emdq4Dpess=; b=S4s06WEibEd7sT9N
	PS0bOjq1gNx5fj7KWR5FUsaDzDd8lDzsXuObGNjLW6eOZOUOSe/q7u/+/igiKqZ0
	Gy8ADhVrQ/aoA3PKs9ai5K94ER/IqM9couZcjaWIDG7Ecf2qCaVrA0w439YCCDUK
	Q1xL2aeXDZGklj1Wds1w26CBGPm6t/qDTU7oy1XW4ti9REcTI9qX2O8t3E9ETZ7l
	ZGPTMxDVrU/UDrofPLt3m+7kupCbCCUxYzeNAqiFC7MKX2jECEglOmoo7zoV6uMh
	GmCw+zx5ysfBUWuOlkvBnR8VtsiLAYUzCerLlo1GCJxYnx2tL6Cc6Os8iONUi3fF
	ioQrIg==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8hrmp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <spacemit@lists.linux.dev>; Fri, 11 Dec 2026 15:02:15 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f039529bc2so326565e0c.3
        for <spacemit@lists.linux.dev>; Fri, 11 Dec 2026 07:02:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797001334; cv=none;
        d=google.com; s=arc-20260327;
        b=W9YTgoKUHgBIZ82f5NQ2CiHrQhnk+i1fQUYeY0YixwlxScWiBfIor98y/JdelFFwuA
         gPTCEiQjnN5R4YekSyz+Onk6VOVm1ItGV0HFoQFy0mhBhXM5Gi0UJmGGv6PV5d0hqUbh
         FNtsTnbRIAbeOjqL/8NhkAAeOnVoM62KBYy24y4SOEUKVSEXMvKVsyuUSIbG0w7GhGAx
         8gelXzDmFdOWPe7jfFspphDBuLRutwu7TIBgbP59/UOC54/rHXzC9yzjlgRFiOlKL6/d
         nWBAlE7YPvH8+RdH9TzG0f+q0L2daNE0kChRsZcJ4VOeB3CrxiDUXIh2R2TmctZ+ypws
         J66A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=T1xRquBuSMa9AhvNCUAOic6xKZuimdvG2Emdq4Dpess=;
        fh=AmZIns1TWHlskdewlI0jr8L4JwE0yqheuA/fMiqUWX0=;
        b=IBFukAFYvQdS3YtPxvYbLark6HWWsrX/Y8cqAbN9jUKo0Qqi2U1owZA7Il10389hhj
         jhnmZMnoshgMwzvVLrWrD9uL/Cr2vwfElEhZL5rMGqvZjmGbPOlmyJcu+VHNTGVs3X7q
         BU0l3gbW5eUf/5VXL+Q1ikrjzVRfwGrriUsjrHKGDZTdbMpBrCU/5x8S1Wfuir0iKffx
         w+jYC1XUQhNGtrIDMtBuFTM10LDwE4umYQ0Ne/J2V4KDW/sRGBtbZOXaTqKIp46VwlDv
         ALXlChQ3HkdZs+iAPSo7cMcMvuaBaJYicLHKsF4Jk1+rjlabzPpwitUKtohDzXk5E6/P
         tfQQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797001334; x=1797606134; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=T1xRquBuSMa9AhvNCUAOic6xKZuimdvG2Emdq4Dpess=;
        b=A228TVJpLqsbJWVM5wVVYOuisX9+BEMuRkSjPy5yAK4psNJHbsGrpwfbRPU+kusRNb
         IjwDU0zpk1bNfcRIPrSVFtkrScLPUIKu6QAi+Ij9R66blg4FdqlbNOdGlwGwnX/1s/k4
         UNIniZNWjDy4DRIkpEvolfOv/+QYHgPKUE+4UtVxqpdLByFw7+75ZCH48yVJYwfznVpH
         dhDiK1Yn0FgNH2HqYbpRtbdYdR5vrlYzMj022Su0LDdn3v40ouPCQV8aXRR9eHaN6Sc0
         GBAchHHzTaNGo9qgbI3OfBGSvOU2BRIwmfeteBAOy3IFQxAfzOaS7Sb615z/p594/nf6
         jkzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001334; x=1797606134;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T1xRquBuSMa9AhvNCUAOic6xKZuimdvG2Emdq4Dpess=;
        b=AphanjbGuAj4twRjsX0uxAd6ElEzIWgWvo7C2szpHVF2tqki9KdzRzY4gIpi+kKsGp
         F/Z9ZnRreBB0NbUHg8L1xG5csSAfo9tJUf1Qg2VlDgGFxdrm11Mv1uIpL0a2qd2pvKiG
         7VfczByqmx3DftjSGU5pOCwaWmJ3P8qnaPDtHGpdwIda7YBcxTUbsibxXhVLLU0cIhWk
         Xvo3DLt1JTCTfBTrph28fC0y9QhUgRGU7gsyhBaA5WRiTyubz+5Sm3xq36MucDgJj/3M
         iPxAC8Ioi9kDymLv4OuisbKJS2CK8KGbdOnUOTZDImtxuE4sgJVT+C7Rji45WNzGxqEu
         hI/A==
X-Forwarded-Encrypted: i=1; AL+hErHoiSS5c8a6dST0MB9VFdvbi4rIHwDecVLyFgp4AnKR/oJbv0Hx26snsH+Dg4mPjO4Wij1GCL0JYQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFk4SthSoTBq927R+MAh1kyFY681wiFdGBEMQt+KVDB6x6YIeip
	UXUfOHLnFMn2axEoXhhXHoQbbh7OL3vqXoTRD4IDN42+Xzs+ezADenQPv1gZ+cuVcLuoKnOSINn
	chP0u6DbjIuhkY7+rcwHTcskXDJns/e9MFLS+BXF6BV94vnVPULqrFFYUjM74UPNiK++BXOw6g4
	tA+uF8/CfhqLPg4RXZxudNGXaqgYU4AgILiJgO
X-Gm-Gg: AZFdTZcOqzgyJsBwv56CHTHr+EiUBdqtCSdZmLKY1XtPAe6Np+dEPA4J7WS8v/pfXJU
	uw3DVyvfFuQ+c3m2iAm5Pz03/gDeDHbUASyDk5zXdekLSMxYAUwQGmp+tyrYSDHWd5qNKhtYK5q
	dp+I86mcIdT8WsotKfVlUoOdIgfxKzGK4558SzsTrNeu6XQHIHTpzoYsAzx1o7e4Ux3dVO
X-Received: by 2002:a05:6122:e230:b0:5f0:460c:c48b with SMTP id 71dfb90a1353d-5f067651e7cmr2709268e0c.18.1797001333911;
        Fri, 11 Dec 2026 07:02:13 -0800 (PST)
X-Received: by 2002:a05:6122:e230:b0:5f0:460c:c48b with SMTP id
 71dfb90a1353d-5f067651e7cmr2709209e0c.18.1797001333359; Fri, 11 Dec 2026
 07:02:13 -0800 (PST)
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
 <CAPx+jO9+5r-1Qes+euXM+vJY8MhT0dMhw-vYj=Z59KONjj0f2Q@mail.gmail.com> <DNBPPXJ9EX1J.KI844SAGT596@linux.spacemit.com>
In-Reply-To: <DNBPPXJ9EX1J.KI844SAGT596@linux.spacemit.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:02:01 +0100
X-Gm-Features: Aa3M54p01Z849h-Vzoahq541dwTWykfSGFe1rc23onjixj8qM-AUuhwnGTOzbWA
Message-ID: <CAPx+jO_i0HARuuEkR==9knoNNFYB0A56pVhJZ9PFwQWnbPxB2w@mail.gmail.com>
Subject: Re: [PATCH] pmdomain: core: connect consumer with supplier via device link
To: Troy Mitchell <troy.mitchell@linux.spacemit.com>
Cc: Yixun Lan <dlan@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
        Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
        Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
        Icenowy Zheng <uwu@icenowy.me>, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
        spacemit@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1OSBTYWx0ZWRfX5+gN3g2xcnQS
 4k3nXcvJ4ERLGKAFd0RlbfSQuUAJBBsg3pqgpJ6BQpq87YHSFTVJ9LwN6iaZjLR2aQWfK22hmOm
 n/bNpHDltjtNYvdsO3OQ0cM3KNdkr7WD9KFrqyRyM+Rsxg53JESAuifRq2ffDYSI4ixAoIdli/n
 /vCLURFolk+ZG5O7OD+0GDFlngMIyDc/Xh6wm2aQWdnCPiPwnjP3AkR3Q8roqbpdwTF3r5On2ww
 sTlVLLBm60nO8ddvycpC3SQFB+zFgY5W3OQaUKIE1P6sOEZJQjJEhcI7sIYsmUe1nhKQr4D/vZC
 EjsQeCNqOPXvBk9TUQ9/JqSuC0tr0EO44qLBIYq4RWHfWHps30gXNvGHlqNKa5WA4qCJjyqk99V
 +/oisjWxTkATs273z6Z95FG1RbQhH6P3bzAx5OYXXR5Z++oI4900pDyt3sBHTPiOBqJRDgQK4Ui
 QJfN8vuIOri6cFjKY5g==
X-Proofpoint-ORIG-GUID: ymZ6bWhXjttqeuRQ8kfK-zUx1530b3bc
X-Proofpoint-GUID: ymZ6bWhXjttqeuRQ8kfK-zUx1530b3bc
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1c1077 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=lv0vYI88AAAA:8 a=_9tSoPPKc3-H4tdDRPEA:9
 a=QEXdDO2ut3YA:10 a=tNoRWFLymzeba-QzToBc:22 a=9qqun4PRrEabIEPCFt1_:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1OSBTYWx0ZWRfX/YmbZfFa3QXS
 OVAZhTv9+umhbiCZaJLbCuMOuA0O/zL+bS3ZGLu+rr5SLpOD9x5WD7AVu8GQ+9/rwmhpSDtOsha
 PGxFU3Oc06kbkna6qUm40a2XMx8b7s0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110059

On Fri, Dec 4, 2026 at 6:52=E2=80=AFAM Troy Mitchell
<troy.mitchell@linux.spacemit.com> wrote:
>
> Hi Ulf,
>
> On Wed, 2 Dec 2026 17:09:44 +0100, Ulf Hansson wrote:
> > > +       device_link_add(dev, &pd->dev, DL_FLAG_AUTOREMOVE_CONSUMER);
> >
> > To properly track the consumer, we need to use base_dev instead of
> > dev, as dev may be the virtual device that is created when attaching
> > by genpd_dev_pm_attach_by_id().
>
> base_dev makes sense, but the consumer is then unbound from
> device_del(&pd->dev) in of_genpd_del_provider(), under gpd_list_lock.
> A consumer that is itself a genpd provider takes that lock again in its
> remove, e.g. imx8m_blk_ctrl_remove() (disp_blk_ctrl consumes
> pgc_dispmix on imx8mm), so unbinding imx-pgc deadlocks.

Okay, so it seems like this was not that easy to fix after all.

In principle we need to distinguish between regular consumers and
consumers being a power-domain (child). Or even better, if we can
figure out a way to avoid holding the lock(s) in genpd when we call
device_del() in of_genpd_del_provider().

Kind regards
Uffe
