Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797057264;
	b=sAkiTKIs61c8YnAxMji2chtHFi6p+sDkSA2vL978oE25ez9Kfu1r8ao1RC89SsD6yetS
	 iCu4OKi4s3ZfAlUvTHySxkaD98N7q9ygirVYhabIYhxd6DX2zXBMjH4zDlufcpRKJsEAp
	 CozELBouj0piRB2eOzMV+2dZ00XgDdxWdr3AtROfhKFa+8p8HafDksiOivkAumgZ3NLqh
	 tfbUpf35iQdQJkxJhP9wRle4FNWEzcJCuN4ZqOEb4FN4C/Vq+3HJUWf8i4f44ZA4yIa30
	 lQyJjScsHaEdzk8KjcOMOVahxPzRWbh7sebQTeArzClxLjoKRqlUOcpfOhol1AaYW2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797057264;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:
	 Message-ID:From:To:Cc:Subject:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IAPImLgSt74yYNaUpNlgDSOlnqRtn6izYvrrUVSMp4g=;
	b=xVJI1g35RK+FYHIYDxgb9J5MNX9KdVsQON+92Jk49Ps9bTQYHriVnB052Uc/zJ8newQs
	 wNXzGDCvSkCPme4BE64b0xcdojzLtu+Dv+jycLqCx5Ay6Ai7wrLKt2SAvB7RXeOvP1nWK
	 2+6DvwPPtbXXTWM9/TbUhiApoCFVpw9rtsz/oNG0IHxqxVgsSl2rlLc/TF2fKLRzt5U/Z
	 UwcAZefCqFZNL3jnOXEr8fTyqj8KZOO80WGzFDnTseDA80ev+DJArvm0YU6W3+phJI9Hx
	 8FVE/5ZJ1Zil2PovyuR//Glb1w32oH0wnefzOcWzLWVcDIBmkDxDylaRGN7wUg5595A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FP39cRQc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YZFwtncJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EACCE606A325
	for <spacemit@lists.linux.dev>; Sat, 12 Dec 2026 06:34:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EACCE606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FP39cRQc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YZFwtncJ
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC58Ywe3027607
	for <spacemit@lists.linux.dev>; Sat, 12 Dec 2026 06:34:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IAPImLgSt74yYNaUpNlgDSOlnqRtn6izYvrrUVSMp4g=; b=FP39cRQc8qlbaMK7
	TH1mHmdfWMWlhj+vwtnOy/UKiQJFBHmBQwb3IbOzlZWVZCvc6iHdMDxfDEpKOQ7G
	Fdcww7m7JgI98B0Dw5Twu18iZqiwqzcexR0dpADS4pnDC082ztJUwGS4DGAXNKoH
	QLpTRHtMhYP69gSvdASvXH8kQYM+uyByTXDqHbYNegFOmdBxHkEbwPOpc8ODT9Yc
	qIP5eZfns04L4C0orKoY0A+g3xgH6eCT1JZ1eT7Ir7ScEp9b7HjDT9XFtzpOepFb
	jrTMrGOKDhzZjVUlVfEzoI/CWlSYpYB6DgBBL0KJ8DQ1H1EJK4W6Kg/tbUPANyKe
	kT6pKA==
Received: from mail-yx1-f70.google.com (mail-yx1-f70.google.com [74.125.224.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykv85an-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <spacemit@lists.linux.dev>; Sat, 12 Dec 2026 06:34:23 +0000 (GMT)
Received: by mail-yx1-f70.google.com with SMTP id 956f58d0204a3-68017322711so2611939d50.0
        for <spacemit@lists.linux.dev>; Fri, 11 Dec 2026 22:34:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797057262; x=1797662062; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IAPImLgSt74yYNaUpNlgDSOlnqRtn6izYvrrUVSMp4g=;
        b=YZFwtncJ6ebAtSel4oALuNKDIrQoF09DdyPe5Jjxn7kc1NPdchIFIsyCHNX+4AdQvZ
         Vfl/eucnL20JoIgeVlpUi0kaovShMDyqC/6cFZYca62FhWSvQc5ZGZ2FO9rT9zJN7lN+
         vT22Q4S7l+yS29I18vM95Jz4DMogGuIobjeYIn2MSgI+aWlX3CS4u0oxkbmXOoOoMoJF
         o7Qc6nh1vDl2nAfqXaOXSo6jH9IAomShGkjjUXiO3nCwk2Bkk/KB2ZmQLjXRXohLbwJZ
         5gatgat9hO7fk/lCqOt4f9mFHObxg8HI4tBVC1GPmxRc0A67OVUqextVmvANb9/Q8Z+Z
         1Now==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797057262; x=1797662062;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IAPImLgSt74yYNaUpNlgDSOlnqRtn6izYvrrUVSMp4g=;
        b=erhSXnX+iKXQeMp4Axe99Gxj71X4XlAEJZxjw7/q8Kx3RMI+/RvRv8JOkKNVyQqshY
         Lo9siX1R1AwS4getD7JmDysaKsD4CBSsh6ll9bFdzgBJoCf97Hv+G5v3cXpc4opooRB5
         tY7fH5kElQHRcELOpiSbgmHca6KDwV0SI3Zsy1K/vEHrxPbAiXhYRqyJGFl0EAPXWpke
         +ozRZ7CB5/H2DXfmlwmITsoo9DEhDkFcLPDPDTF0OZI1mHhmI123mWPOEHxuiDrgU6fJ
         frC7X7uvKSbaVhabW6BalOetU+PTb1Y+hlhpWGKyfa3KDcvs9RfgPAPBWaT7HINBxP0U
         bDcg==
X-Forwarded-Encrypted: i=1; AL+hErEJXLpdTNOaD9ckN2s9YaKgXIR3KMSQF/mOcMTDEYQZI6g4kNpQU42YNq4xaTpYt8hJyycEaD8IKw==@lists.linux.dev
X-Gm-Message-State: AB4q+uEsPDhrKOaKGo5lCefGiVOZ9L0TEKxrXau05c0VE97YGuuDJuoS
	hJniez/KT19JPyGFPKc3+ICxet9YuBXMIdQ/xX1P+5m+DyHTcm4o/q8W1BITnCogSRUj4/61K2h
	9myI+AWoFk18gjFoVAk7hwwW5ivmkoivwu1EWFUaSUHmSVp/h6mjMoL3avKDMAQ==
X-Gm-Gg: AZFdTZfNp1tfI+UYR4VC+gYsKbOnogp5YyzDrv1Oivy/tIbQgbgPgVrtS8lslwnXQJ0
	ywHYwaM7FPDQb+gunhFjddfuYpZ0dT10hzPQDQxWOOtYa620KgUqLb/GAQIanpFDxl2VrrH9lHy
	qR0yMgQh9uLW6J2sNaUyt/hG8Dr0pyB7SHLF7LutJs3aSXgvk7f2Fw8tii3KeL+4/HG37qC4/Cl
	seSTnqnAHU6noi1KEohGDgCD2VHSIi8UkoeXK6I2VZ4phlk2AgmVo2lVy5qVUbfgOJ9D2RRZe+4
	T/Ki/pI7EYdw7KPoijsCJIROai4ZrhoW/X8ZOpw9Y18hEkGNJTSafBSU+C69EibySbIk0Deifz0
	rk3SbBhYDqLu7NBVfi/qbzIhouEvgWd3b25oWCc2JdYApSnovQLHlQrkGQwkRQWS7BcINvHzE5o
	9SCuu2dhfwOUVJbD6to0qT
X-Received: by 2002:a05:690e:408e:b0:67d:927b:5cb5 with SMTP id 956f58d0204a3-68064485affmr211269d50.62.1797057261677;
        Fri, 11 Dec 2026 22:34:21 -0800 (PST)
X-Received: by 2002:a05:690e:408e:b0:67d:927b:5cb5 with SMTP id 956f58d0204a3-68064485affmr211260d50.62.1797057260994;
        Fri, 11 Dec 2026 22:34:20 -0800 (PST)
Received: from localhost ([120.244.9.50])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-68050af3802sm2352790d50.12.2026.12.11.22.34.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 22:34:20 -0800 (PST)
Date: Sat, 12 Dec 2026 01:34:11 -0500
Message-ID: <dba6329fd1dcab98dc8b60f6317db599.guodong.xu@oss.qualcomm.com>
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
To: Yixun Lan <dlan@kernel.org>
Cc: Junhui Liu <junhui.liu@pigmoral.tech>, Anup Patel <anup@brainfault.org>,
        Troy Mitchell <troy.mitchell@linux.spacemit.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>,
        Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
        Alexandre Ghiti <alex@ghiti.fr>, devicetree@vger.kernel.org,
        linux-riscv@lists.infradead.org, spacemit@lists.linux.dev,
        linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH RFC] riscv: dts: spacemit: k3: Disable the ACLINT SSWI node
In-Reply-To: <20261207074256-GKA170650@kernel.org>
References: <20261204-k3-dts-sswi-disable-v1-1-a852d915128f@oss.qualcomm.com>
 <DNCX31CXPHLC.37WA7PGMYW1Q4@pigmoral.tech>
 <dae3d6cf369264b2aff9defe3089cb0b.guodong.xu@oss.qualcomm.com>
 <20261207072305-GKD107080@kernel.org> <20261207074256-GKA170650@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDAyNSBTYWx0ZWRfXz6gpd22TiwvZ
 63AR2z6T0Lb7D3NoF3+dPwnInmSL3g4JeeoKUdww/8Z/lTVR7m1ZszpQ/2gMBNxnW+U2jQaKhQs
 n/QPW3XqJivtJdxhVxk+BXlmLCXDvig=
X-Authority-Analysis: v=2.4 cv=c/8+0h9l c=1 sm=1 tr=0 ts=6b1ceaef cx=c_pps
 a=S/uc88zpIJVNbziUnJ6G4Q==:117 a=38Z97H8LnFdPCfNg/9Oelg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=qiASNBr_GpeWl76xmWkA:9 a=QEXdDO2ut3YA:10
 a=nd2WpGr1bMy9NW-iytEl:22
X-Proofpoint-ORIG-GUID: eeBREOvTgwzbteMrP5esjiDcH-rQgUv3
X-Proofpoint-GUID: eeBREOvTgwzbteMrP5esjiDcH-rQgUv3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDAyNSBTYWx0ZWRfX5/9jDVjqGXoC
 6k8oK29sWSUu45wh6+eVzRq0lDO8plZZSiIkksBGi4dD+rLUAmx0sadbPDS8nGQuMZsegLjqoHz
 Zkv2pXjnkl1XzMhAbByEslYlgr5YAlHGtzrGHVxzPobUXKKovuhP7sjfDubS3Sy+Mksuzlb6OEg
 K9sLRG4o3NSmYPOC6NNFnQ9O6ThpR8VFXLBHBWafLen/JdYi64q0ljh1FUpoaqWI/IqQBOYxryl
 YuQyDtK2bkKIqggwSzg10QOP+lY/9SKJOZO8T0qAaL36caPgQsFV7Bu77ka6lgl9xLab9XCFNAn
 ZzgZT//3TkxX5LOCV4qW0gtQ6ljNJ1GpNQkOcds0Flv2UCjC921QAfr0gVoiSthghgEz495JqiR
 90iYtjj70556z+SWn8ReVVtemvitpbPm7CH0Wi1e93IBCFt2paqYeFsyX/iqJ2b1hmLVcIXMxK7
 1VctvPuJCBni2hCbGBA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120025

Hi Yixun,

On Mon, 7 Dec 2026 07:42:56 +0000, Yixun Lan wrote:
> On 07:23 Mon 07 Dec     , Yixun Lan wrote:
>> hi Guodong,
>>
> ..
>> > >> +			status = "disabled";
>> I'd suggest to set as "reserved" status which mean it should not be enabled,
>> and can you add a brief comment for it? To let people know why we are doing 
>> like this

Thanks for the review. Will do in v2: "reserved", with a comment.

>> This approach could also apply to aclint_mswi and aclint_mtimer, which are
>> not used.
>>
> Correct myself, aclint_mtimer is still used by opensbi, so keep it.

According to Junhui, aclint_mswi is used by OpenSBI too. His commit
cc6371a7f519 [1] says:

  "MSWI and MTIMER for machine-level firmware such as OpenSBI, and SSWI
  for supervisor software interrupts."

and his cover has this OpenSBI log [2]:

  Platform IPI Device         : aclint-mswi
  Platform Timer Device       : aclint-mtimer @ 24000000Hz

OpenSBI skips a node whose status is not "okay". Would you mind if I
keep both as they are in v2?

[1] https://lore.kernel.org/r/20260918-k3-aclint-v3-6-cf4fd4050e14@pigmoral.tech
[2] https://lore.kernel.org/r/20260918-k3-aclint-v3-0-cf4fd4050e14@pigmoral.tech

Guodong
