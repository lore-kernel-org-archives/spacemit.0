Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.59.177.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796355328;
	b=StgsbgfcHz97kCYae4hnTmD9fgY2K+mV+pnYrWsHOKLMYXwqzOzWvmpg/l6LnNmf9blG
	 BDbU0jYuz96Zj37g732abu1Ssr9867cbbQqC/dqoDacs9EE4TY6VToC+Q1zZivaH1UxVd
	 kOI+MMtZdztE2E67+c6fEk+FhpQAHQsGGYA/KD1yBTZfN9aos6qG1OICCrYXPtLhmB9GI
	 Iy1FjpfdK5p6bySuCosKQ1pZeuni5+p8bhydk097+6TfUvzcL3CXuxuHFVBelZbChWxAN
	 6l7BZshDX5pHOZRtxZkk0zWM/88/JQWqLtPPU0LztlIWTvXBLiMtPIli4vM8Vmt8Qlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796355328;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:Mime-Version:
	 Content-Type:Date:Message-Id:To:Cc:Subject:From:X-Mailer:References:
	 In-Reply-To:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=7btlTHEvxSIaINcedsse8aYuOpMelHg1vm3/6BK6Q/4=;
	b=kv2ampwMeXWoyBMeHVCZYuUPEcmOjDRCk0jbtrtwB6AjYsBGcyQIITeHgG969XCE3w4i
	 riJ+DtxfjeJGzOd9/3JIh7jqtjol3Bpn3Rmm8qXaW5OogDUoBVvmCVuE2yhedqIHoKOO8
	 5JlTOV8TUP4X9ZIGH1GQGa/xss/yWn2TBLDyIAu9mygvQdplnP/LvuccyrUasGeFBmHA0
	 LZ5LDeIw16+MIiVVE7Q0OkU76jjqeTYZv2ZNm8MbxFTSjQ+4p2Gjw831EyI66eEIRhwBr
	 tNtGDJnY9DIGJjzFusV80H2T2KSSHy6pbvKandwptpud/f0+BO2pCdOP+YVmr+U+hmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux.spacemit.com;
	spf=none smtp.mailfrom=linux.spacemit.com;
	dkim=pass header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=oc60WW3Z;
	arc=none smtp.remote-ip=52.59.177.22
Received: from smtpbgeu1.qq.com (smtpbgeu1.qq.com [52.59.177.22])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A824A606A322
	for <spacemit@lists.linux.dev>; Fri,  4 Dec 2026 03:35:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A824A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=oc60WW3Z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1796355294;
	bh=7btlTHEvxSIaINcedsse8aYuOpMelHg1vm3/6BK6Q/4=;
	h=Mime-Version:Date:Message-Id:To:Subject:From;
	b=oc60WW3ZxTU77ckZBbDuA2NVEJcUiTv2p2u89aeaRzLyXktH1T8QMuPCuuWY9+Tkr
	 90RuKUELl1Fj03qtPf5fM4cAitELVodON1TEG9frqPTCY6LILvQRYmd/OTRJ2YcJvW
	 r91iDCNgGglAclJUhh/KlbOUrsCPnJXp1lj0qI9U=
X-QQ-mid: zesmtpsz8t1796355287tc1c5fcd9
X-QQ-Originating-IP: sZrMZKAyMyC6p06yo4b2IFDAAwDVXuSWWiV43etwP/U=
Received: from = ( [183.48.244.222])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 04 Dec 2026 11:34:45 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 2147504190371659535
EX-QQ-RecipientCnt: 20
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Type: multipart/signed;
 boundary=35490be90802654274da067ea4fdb2b6f4b14f19f7c05d46ac5658d2666b;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Fri, 04 Dec 2026 03:34:44 +0000
Message-Id: <DNBMSX1298IG.189SASQWTB5M0@linux.spacemit.com>
To: "Krzysztof Kozlowski" <krzk@kernel.org>, "Troy Mitchell"
 <troy.mitchell@linux.spacemit.com>
Cc: "Daniel Lezcano" <daniel.lezcano@kernel.org>, "Thomas Gleixner"
 <tglx@kernel.org>, "Rob Herring" <robh@kernel.org>, "Krzysztof Kozlowski"
 <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>, "Yixun Lan"
 <dlan@kernel.org>, "Philipp Zabel" <p.zabel@pengutronix.de>, "Paul
 Walmsley" <pjw@kernel.org>, "Palmer Dabbelt" <palmer@dabbelt.com>, "Albert
 Ou" <aou@eecs.berkeley.edu>, "Alexandre Ghiti" <alex@ghiti.fr>,
 <linux-kernel@vger.kernel.org>, <devicetree@vger.kernel.org>,
 <linux-riscv@lists.infradead.org>, <spacemit@lists.linux.dev>,
 =?utf-8?q?Fr=C3=A9d=C3=A9ric_Mah=C3=A9?= <frederic.mahe@cirad.fr>, "Iker
 Pedrosa" <ikerpedrosam@gmail.com>, "Anand Moon" <linux.amoon@gmail.com>
Subject: Re: [PATCH v4 1/5] dt-bindings: timer: Add SpacemiT K1 timer
From: "Troy Mitchell" <troy.mitchell@linux.spacemit.com>
X-Mailer: aerc 0.21.0-reader-ipc6
References: <20261201-spacemit-soc-timer-v4-0-738bd5a1f8ec@linux.spacemit.com> <20261201-spacemit-soc-timer-v4-1-738bd5a1f8ec@linux.spacemit.com> <54842438-6569-4144-a63a-ba6ee04d3dfd@kernel.org> <DNA0STECN4Y5.333G3CELZSPL2@linux.spacemit.com> <ff361636-cb9f-44ad-801b-ee129cf4bba1@kernel.org>
In-Reply-To: <ff361636-cb9f-44ad-801b-ee129cf4bba1@kernel.org>
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpsz:linux.spacemit.com:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: MMnP0fEUKo/hGfH3U42gIzlower6mBUXvlRrY2ayz66F+GS3H0ruhsKM
	OMOE+iQSUpgtHdQwpHt8znGUyDvN3ihR16XFCtTvvL+KDoGUkqrCrmfkx5Nu8XiUslt2RWK
	iUVuTW+QaCMpAt/LBjHHBhbkAedDVEtXvWxSM1AUinHIlW0sN+QEm8trzRGptkO82FE5I3G
	gll7mN62tHcGCrst3rHC/QEner9p1Ke4nzx4yfBj1rgw4lSxYnZo2BRG5t2dPWa3XJOaaCV
	NbgaTuZ2ZmoTL5Zz1ZcP+m96KFsCyNT1LBnI5DuLSIyYiIOH0wboLBcZzBRjFQeBMQybptV
	pX3PtAtXN4+lpopfPM7xz0GJv6FRCTd2sVzST/SXoKULalp7hLe07EPrGCuHxQv9nPA4ele
	MEweFHnYl3dcNKRMWc9ZKWoTAhpCyn8qVebySWLny7Bh5KlGe8QrxjBeE93eVAp2DJAk8hg
	EIoEIYWlVB0L+1ogMsYHN+sEbLhTtODQSnEKm5Ow7NI9RE39WCq8x5OpP91+TpvJ3Moqmkl
	QN2C3MjOQqjsq32xG0yxuFv0E3a4f2/anFOKG6yhmTzfuWeouM9SHysBDMZmxBGgvQJOAoz
	0HdFq3pHrAjP+iARQmIhASNExyQs3046ZaPJ+8PXINgUr9yRII2agv0ZBSlnV17OApebI8A
	yytUyfopIN40r6FcGHcm2J6IJRiJeXLap+5P1btNjRr8qFRdNOBnNnl+V770hj+qKHgO5m3
	eXjoR/eB9jrNqXoChphsONPjbrgE2S24tigFUjNvG0A3UQT5lTNgaAA6Q6Lv2qhgklxJwtR
	M6bHb91wnMrAEp01XaInhWgyWaC0Bam0ICmd5fqmPKjoAFwhlrt8vHMOBtmXHpRGiJmuAeR
	QCPqPQHsinTrpt3i4RIf/tFLt1avkS6UUQ30xcbfLNT0jK1OihltqxjX7jhzkzSCtpWviLf
	ZEyxcOIx22kD5npYZF87esVj4PfnW3KRkA0zXqVoaPp4tzV0QE+iwx5BEIwaFMtaCy7UXW+
	Vyw57GtQ0hZYgLVgeZ/zWLu82zW6GpxN9JHM3oxnMwewNrkbVYKna7aIS/5vW4+g6Anu79h
	DEDomPvx9EH
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
X-QQ-RECHKSPAM: 0

--35490be90802654274da067ea4fdb2b6f4b14f19f7c05d46ac5658d2666b
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

Hi Krzysztof,

On Wed Dec 2, 2026 at 10:48 AM GMT, Krzysztof Kozlowski wrote:
> On 02/12/2026 07:07, Troy Mitchell wrote:
>> On Tue, 1 Dec 2026 10:50:16 +0100, Krzysztof Kozlowski wrote:
>>> On 01/12/2026 07:01, Troy Mitchell wrote:
>>>> Tested-by: Fr=C3=A9d=C3=A9ric Mah=C3=A9 <frederic.mahe@cirad.fr> # BPI=
-F3
>>>> Reviewed-by: Iker Pedrosa <ikerpedrosam@gmail.com>
>>>> Reviewed-by: Anand Moon <linux.amoon@gmail.com>
>>>> Tested-by: Anand Moon <linux.amoon@gmail.com>
>>>
>>> Drop Tested-by tags, not applicable.
>>>
>>> Please do not add them blindly, when they make no sense.
>>=20
>> Sorry, will do. I'll drop them from the binding, the K3 DTS and the
>> MAINTAINERS patches, and keep them only on the driver and the K1 DTS,
>> which is what was tested on the BPI-F3.
>
> For the DTS they should stay - the are valid. Only the bindings and
> maintainers file are non-testable on hardware.

Both Tested-by tags are from testing on the BPI-F3, which is a K1 board.
Since the K3 DTS patch only gets compiled into the K3 DTBs, that code
was never actually executed on hardware, so I'll drop the tags from
the K3 patch as well.


--=20
Troy Mitchell


--35490be90802654274da067ea4fdb2b6f4b14f19f7c05d46ac5658d2666b
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iJcEABYKAD8WIQSL4Ay2cExaPXAQcU2YCe+A+TM0LwUCaxI01CEcdHJveS5taXRj
aGVsbEBsaW51eC5zcGFjZW1pdC5jb20ACgkQmAnvgPkzNC/+twD/RmRBoW4fSG+1
/GScJnQNXsbTRNqLrO8orm9Mia3V/04A/iDlC1JHZ4BJ96UokGCzfIwIc4plmCRP
QEt4QcdVq1AJ
=lwhP
-----END PGP SIGNATURE-----

--35490be90802654274da067ea4fdb2b6f4b14f19f7c05d46ac5658d2666b--
