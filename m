Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797094868;
	b=Cc1y6XW+yF6WY5olE0T+yBBDlsTScKthGRUHha4zEMNdriu+/7N9Db2+m4APkTXXCtXu
	 sG8B8uqrU120rHlje4lkSXJUVrbDMIHH4NvkJfTJSH3u1mwedeiRLHPDeF0hRHp+LOyk6
	 7n63PNhYlqaQCaBxuJ0wc5sO6Fsjh18y6U0BRAN4KNZ/bb161TbG9LYDqrdNsFovOBbFc
	 oI8LE0cH/4WP18Eru7FcFUcTiRpJv25POvI2yqYLSjT2q2roP7Zkq93NtfeAOjyoYj7Rv
	 5zNab/U3RWswDIy9Tv7DDAxNePvrrIhJz/CpIx3x6lK5pKQlzof5AzMHNfD08Mf5Dqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797094868;
	h=DMARC-Filter:DKIM-Signature:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:From:
	 To:Cc:X-Mailer:References:In-Reply-To:X-ZohoMailClient;
	bh=z8sGtf3eoOGuVF54Hop/yV63y5ekAFiirJybDGxTHuQ=;
	b=qZZ9yWup1uGRsnXuOPJdvEItusmCzsBy9CYfrSsgyilfVCcd2abspBsUPELrwbgIaZyn
	 Q/7u8QX0uDvCiIdXVYdu1z5XVeGw0LO7hO5qp8Gwof/qeQ5VgY0v78esk7tb/qv89ybow
	 FXMJGGGuEy0D7b0jrIuCb8fz1EmiplzJ05jiQyAyNV0ltQe4Pub72PbV3Q+WSKuyT23rA
	 UyPjK/0CV70/axgdQIMetkaUzL0ayy6YPq+jNk02MOEXEOwusadbJuGq7IBgtHTj0N9AG
	 R2Xpt9BYsdfamDUzNXmCbCSVQQSlAA21eOBy7cRO4AAlUsSMlnw45fJmbSd/eedjzYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pigmoral.tech;
	spf=pass smtp.mailfrom=pigmoral.tech;
	dkim=pass header.d=pigmoral.tech header.i=@pigmoral.tech header.a=rsa-sha256 header.s=zmail header.b=QZ705aOX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com [165.173.182.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DB46606A31A
	for <spacemit@lists.linux.dev>; Sat, 12 Dec 2026 17:01:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DB46606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pigmoral.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pigmoral.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=pigmoral.tech header.i=@pigmoral.tech header.a=rsa-sha256 header.s=zmail header.b=QZ705aOX
ARC-Seal: i=1; a=rsa-sha256; t=1797094727; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=LpuD8XHAD2HpCT9JI7qCMsswMJ+JX6vkU8XxfkQcI8td2YxlG7Yst875yGgPOHfIRiYVoN+yzWVGmdSohgH5kFySyWsrXFjAwf5t7sgUScKKX9OGIjs/aRd36iionqNB6znj8oMJwZtYFukxZky8lO7Ve3QEV6CpNbH7kTK7Exk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797094727; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=z8sGtf3eoOGuVF54Hop/yV63y5ekAFiirJybDGxTHuQ=; 
	b=XyEMLxn0FS7unqYt8Fmj/BF1/mt2RApSxxSuNo6qei/GKmwKiDa9Nd7SHRbQhWrCA/iW3rdh3rrYZdICfyTjLcaoFQl7zanztRUqpKCdN4KgQUR+2+Cos13X4g0B6btDzBcUfqIaf4ixrEngZXnqXq+LLqyqzqC4joB5i7p04l4=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=pigmoral.tech;
	spf=pass  smtp.mailfrom=junhui.liu@pigmoral.tech;
	dmarc=pass header.from=<junhui.liu@pigmoral.tech>
DKIM-Signature: a=rsa-sha256; b=QZ705aOXIoe4Z4ZDXLjBodc771BGvhGhUyZjsxfftLVpAkQnRGDQLXsmrksMQlpm4k658rWPa5xNdSRSyVP5aECWIjKmGCdpLGtrtMXZkLMT10lgYsxpsz1jVLbQxGEdeTrVVOPnsHEd4veiBcDt3c0mEmko+DNtE4GlWz5SI6Y=; c=relaxed/relaxed; s=zmail; d=pigmoral.tech; v=1; bh=z8sGtf3eoOGuVF54Hop/yV63y5ekAFiirJybDGxTHuQ=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797094724642806.730746768663;
	Sat, 12 Dec 2026 08:58:44 -0800 (PST)
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sun, 13 Dec 2026 00:58:35 +0800
Message-Id: <DNIWWR161JUA.3ERM361S3S0A8@pigmoral.tech>
Subject: Re: [PATCH RFC] riscv: dts: spacemit: k3: Disable the ACLINT SSWI
 node
From: "Junhui Liu" <junhui.liu@pigmoral.tech>
To: "Guodong Xu" <guodong.xu@oss.qualcomm.com>, "Yixun Lan"
 <dlan@kernel.org>
Cc: "Junhui Liu" <junhui.liu@pigmoral.tech>, "Anup Patel"
 <anup@brainfault.org>, "Troy Mitchell" <troy.mitchell@linux.spacemit.com>,
 "Rob Herring" <robh@kernel.org>, "Krzysztof Kozlowski"
 <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>, "Paul Walmsley"
 <pjw@kernel.org>, "Palmer Dabbelt" <palmer@dabbelt.com>, "Albert Ou"
 <aou@eecs.berkeley.edu>, "Alexandre Ghiti" <alex@ghiti.fr>,
 <devicetree@vger.kernel.org>, <linux-riscv@lists.infradead.org>,
 <spacemit@lists.linux.dev>, <linux-kernel@vger.kernel.org>
X-Mailer: aerc 0.22.0
References: <20261204-k3-dts-sswi-disable-v1-1-a852d915128f@oss.qualcomm.com> <DNCX31CXPHLC.37WA7PGMYW1Q4@pigmoral.tech> <dae3d6cf369264b2aff9defe3089cb0b.guodong.xu@oss.qualcomm.com> <20261207072305-GKD107080@kernel.org> <20261207074256-GKA170650@kernel.org> <dba6329fd1dcab98dc8b60f6317db599.guodong.xu@oss.qualcomm.com>
In-Reply-To: <dba6329fd1dcab98dc8b60f6317db599.guodong.xu@oss.qualcomm.com>
X-ZohoMailClient: External

Hi Guodong,

On Sat Dec 12, 2026 at 2:34 PM CST, Guodong Xu wrote:
> Hi Yixun,
>
> On Mon, 7 Dec 2026 07:42:56 +0000, Yixun Lan wrote:
>> On 07:23 Mon 07 Dec     , Yixun Lan wrote:
>>> hi Guodong,
>>>
>> ..
>>> > >> +			status =3D "disabled";
>>> I'd suggest to set as "reserved" status which mean it should not be ena=
bled,
>>> and can you add a brief comment for it? To let people know why we are d=
oing=20
>>> like this
>
> Thanks for the review. Will do in v2: "reserved", with a comment.
>
>>> This approach could also apply to aclint_mswi and aclint_mtimer, which =
are
>>> not used.
>>>
>> Correct myself, aclint_mtimer is still used by opensbi, so keep it.
>
> According to Junhui, aclint_mswi is used by OpenSBI too. His commit
> cc6371a7f519 [1] says:
>
>   "MSWI and MTIMER for machine-level firmware such as OpenSBI, and SSWI
>   for supervisor software interrupts."
>
> and his cover has this OpenSBI log [2]:
>
>   Platform IPI Device         : aclint-mswi
>   Platform Timer Device       : aclint-mtimer @ 24000000Hz
>
> OpenSBI skips a node whose status is not "okay". Would you mind if I
> keep both as they are in v2?

I checked this with OpenSBI on K3 Pico-ITX, with both M-mode IMSIC and
ACLINT MSWI enabled in the DT. OpenSBI reports:

  Platform IPI Device         : aia-imsic

IMSIC can provide M-mode IPIs, making MSWI redundant in this
configuration, similar to SSWI in S-mode.=20

So I think it is okay to mark MSWI as "reserved" as well, using IMSIC
for IPIs in both M-mode and S-mode. MTIMER should remain enabled.

>
> [1] https://lore.kernel.org/r/20260918-k3-aclint-v3-6-cf4fd4050e14@pigmor=
al.tech
> [2] https://lore.kernel.org/r/20260918-k3-aclint-v3-0-cf4fd4050e14@pigmor=
al.tech
>
> Guodong

--=20
Best regards,
Junhui Liu

