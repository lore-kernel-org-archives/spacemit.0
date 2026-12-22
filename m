Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797971901;
	b=NdgL+1XUktjMaXZ0SvKgI1iMDEBQ7KEYiu5SUvEtFYbv54cnzqCxD/VcC+Q+BYg68y0Z
	 EP5EqPoLgGFYwZwy9DfyfQ5QbF17uW11iLVpXyBzX+z4kVdrS4CyGJEKL/DGlzv1ASXUh
	 n6YAAs3AJWIRhTDPGjOYNCMPyEJ1Aw89pJoh1+ZdInDOVh/wsCEIl29Qg//3b302aUstj
	 LI1pRQJuWGohp4UETtNODmhggiUwxPb7yaZWfnfu7JRnmebxAKWoNX+iugmrB825K+pDE
	 bUwKHWdp26IDFKJ+iYWJQZOcChV8bAeBCZgQXYd2QIUVOsDEsVoqE2aMLdZASKzLcnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797971901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type;
	bh=OeXPetyfwWU1U0bhdvX9jWqPCSyteARdK8op8WBftY8=;
	b=TqziVTi77/H959sJi44UepElp9OKyDJ/XfggfikEcYopEOhgHxV2EpSBYDdz2p8WDpXz
	 xS9c4JGY8FV3aCVkj2rHFc2Qk++Pi6Urre5iA//v9sBGdu5PkLZU4sGdGtLemjr1srlMb
	 +BqNNzwfIwUBUHZg+puKCLj/0TDfAcrWNJ/fzBRis465EahrQ02pNfbtbsKu3QJXeHyzj
	 JjcpoBeaW7puEJu8cLad57ppSU+3Bm5i5jjAo0feb0wX+I0cvvhwp1nOmxV8/wAAkqFD7
	 Cya6AsI6/2Ucgl/btQnkrYEIt5VQT9qGaPDG1sj3qMsqDhObpGy2WPoRqbKk/GT/xWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Mw/pkLKI";
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A8D6606A338
	for <spacemit@lists.linux.dev>; Tue, 22 Dec 2026 20:38:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A8D6606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mw/pkLKI
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38d03109f4cso375593eec.0
        for <spacemit@lists.linux.dev>; Tue, 22 Dec 2026 12:38:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797971900; x=1798576700; darn=lists.linux.dev;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OeXPetyfwWU1U0bhdvX9jWqPCSyteARdK8op8WBftY8=;
        b=Mw/pkLKIPCyygW/PWGx9qfKZyvEqZiMlMYzlk0W9yUPigron64ymnpVsgckfVN0Oen
         fWLkH179iDGybC+XdDaoimLMTYwYCxFDcE7pS1BK8npeY8ecEsMaQMO+ROp0yjVyr6Gb
         VOjistYsVgegZ7pYtOVVEtI/laFjYMRtJXdb0iNNMf3oRcH77Tig5qyySUPuXjIp7JTT
         NAvbB4swRBJ6u7ow3QkRTpDG3mL45wwF0QGi/MpDKuTFJ0oPYtC7ngBNX3bjigYklRjj
         AIAsXgCQlNGzTYbOgC0an1JISCF4r07Byufq+8M5DFftcAEKIhOd4/f87G18Vhp7mR1b
         ezVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797971900; x=1798576700;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OeXPetyfwWU1U0bhdvX9jWqPCSyteARdK8op8WBftY8=;
        b=1WNWLic99hyL1isId/TiCJi8FjzfC1m8EtWNt+ackS9kusgnGOLdcoZXDkadGHUULd
         3Rxe1W6n/ucAqc/xEI5Gj0DXqvohIifESoLCxoPBD781oPDR8JwiHu3whEr2YyEEiNkW
         irwX2KMnDjFaniywguUrbTAXp0aafOjwCIkdgiS8QpX6FYvU5PdOeU/FcX0zCMGoNojn
         Z36MeRqOfhNUJO4l/WsXHbLjfBjrG2EdP1n65SP+J4efTO3+tW8nbp/qh0Xo/xyr1206
         M5J8Lp7A1cKI/dNlsPyrty511DUWno47lnPczk7S3kQxnqpbuvUNzefGpYc0Ldzlbxu9
         DplQ==
X-Forwarded-Encrypted: i=1; AL+hErEfPP3mhQY2qRZXOX87sNspWWnutRerIXRNpiE5/sJqs/+pmDe5aT3BFoUYVdz6n6V0co2A2RxP9w==@lists.linux.dev
X-Gm-Message-State: AB4q+uHOBVuLlD76CQdwpWvQzKb7flt5Djl2AYpAabD9KTd78FQvVQ2V
	Z0huBcg+sCqsscmxT++0b3BRo0vnwJMgKllM7RycxJd3IsmpMkUeOHan
X-Gm-Gg: AZFdTZd9wY4WQyYmIica7HQfbF7fzeHS6DsS/FFWfNtUI1mn4aW/0obtQwa2QZpdMQ7
	lWnqolc0SNxuTHE7+XOEh0oEQr3IX2Qx7yaOxLdrzU3oMGAFvmrRcfxirh0lewClKtbMQ5KqebQ
	1ZR/RHFJW1WdMvx+sLfTZm7QYAIEShzvqNMyWL33GaFETnS6fkWY3zY4o6yRq/yluXxiDeT95fF
	JqHF5l7tZpwREqeYLXSvOI7zDgt6369kJRCXE350PuUBoIC/KxJvcPJOIHlqNTtQg7IdD9ULyeS
	7wXrgMuZx1jZp83xkDbBekK/UhFHH1vmsmMVT/9gWGdWAVDDdbIkQxUtU7uUlI5CAQ7qgr2KgY2
	npufSFJAXMg2rboi7u9XAbFNq2rfxfoDVqoqSsiNaPFBdUlQG8rvxM2teWmwof6FiGIwiiRytUr
	TPm+4u9okuVLYq7oEyK9+SPl3lwK+rLTXImHUPqvTpcOFOXDl6eTh0cCaH3uVsaMLNO4FlCKUOC
	qRntLPIfkWU+sE9XTtkqyJrO9p9jtxIq2mwp5IiRtxvobCc0v5oDeabVC8K7EMPaZ3VWMAx73Ic
	Dl39uvjWXJRZaK8z8AKPCYwZCkGDBzUZfOGMhfdUWOgv69R822vk32V07PYD
X-Received: by 2002:a05:7300:dc05:b0:38a:91d3:1ccd with SMTP id 5a478bee46e88-38b182066a6mr4837207eec.5.1797971900262;
        Tue, 22 Dec 2026 12:38:20 -0800 (PST)
Received: from strix.localnet ([197.250.83.30])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm4025860eec.29.2026.12.22.12.38.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:38:19 -0800 (PST)
From: Stefan =?UTF-8?B?RMO2c2luZ2Vy?= <stefandoesinger@gmail.com>
To: Yixun Lan <dlan@kernel.org>
Cc: Ulf Hansson <ulfh@kernel.org>, Paul Walmsley <pjw@kernel.org>,
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
 Alexandre Ghiti <alex@ghiti.fr>,
 Troy Mitchell <troy.mitchell@linux.spacemit.com>, spacemit@lists.linux.dev,
 Icenowy Zheng <uwu@icenowy.me>, linux-pm@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org
Subject:
 Re: [PATCH] pmdomain: core: connect consumer with supplier via device link
Date: Tue, 22 Dec 2026 23:37:17 +0300
Message-ID: <KgtHsmsyQfqP7RAnBwXyoQ@gmail.com>
In-Reply-To: <20261209065644-GKB92780@kernel.org>
References:
 <20261112-01-pm-device-link-v1-1-8932e0862378@kernel.org>
 <GeX11p9TRk6WFUNHgqnoWg@gmail.com> <20261209065644-GKB92780@kernel.org>
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPartWn3SnbMFQDC1_4AzPs3wKQ";
 micalg="pgp-sha256"; protocol="application/pgp-signature"

--nextPartWn3SnbMFQDC1_4AzPs3wKQ
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"; protected-headers="v1"
From: Stefan =?UTF-8?B?RMO2c2luZ2Vy?= <stefandoesinger@gmail.com>
To: Yixun Lan <dlan@kernel.org>
Date: Tue, 22 Dec 2026 23:37:17 +0300
Message-ID: <KgtHsmsyQfqP7RAnBwXyoQ@gmail.com>
In-Reply-To: <20261209065644-GKB92780@kernel.org>
MIME-Version: 1.0

Hi Yixun,

My apologies for the late reply. I didn't notice the Email even though I wa=
s=20
CC'ed :-( .

Am Mittwoch, 9. Dezember 2026, 09:56:44 Ostafrikanische Zeit schrieb Yixun=
=20
Lan:
> Hi Stefan,
>=20
> On 22:33 Tue 01 Dec     , Stefan D=C3=B6singer wrote:
> > Hi,
> >=20
> > Am Donnerstag, 12. November 2026, 10:45:43 Ostafrikanische Zeit schrieb
> > Yixun>=20
> > Lan:
> > > Connect downstream Power Domain consumer with the supplier through
> > > the device link API, So when the pmdomain driver is unloaded or
> > > unbinded,
> > > the consumer can be automatically notified and purged gracefully.
> >=20
> > I ran into the same issue with the zx297520v3 pmdomain driver I submitt=
ed
> > [0].
> No, it's not the same issue..
>=20
> The problem I'm facing is the pmdomain act as a provider and the other
> devices, like GPU, Display as consumer. While your case here is
> parent/child relationship, the pmdomain act as a consumer..

That's the same issue here: pmdomain is an MFD child and acts as a provider=
=20
for USB. My pmdomain is not a consumer of another pmdomain

> Stefan, can you confirm that the patch I submitted here will _NOT_
> solve your problem, I think it's two different issues.

Your patch fixes the issue: With your patch, when I unbind the MFD child fr=
om=20
the pm domain driver, the USB consumer gets unbound too. Without your patch=
,=20
everything seem normal, but the USB controller has a dangling pointer,=20
resulting in a kernel panic:

root@OpenWrt:/sys/bus/platform/drivers/zx297520v3-power-domain# echo=20
zx297520v3-
socsys-power.4.auto > unbind=20
root@OpenWrt:/sys/bus/platform/drivers/zx297520v3-power-domain# [  287.4849=
64]=20
PM: genpd_remove: unable to remove usb

root@OpenWrt:/sys/bus/platform/drivers/zx297520v3-power-domain# cd ..
root@OpenWrt:/sys/bus/platform/drivers# cd dwc2/
root@OpenWrt:/sys/bus/platform/drivers/dwc2# ls
1500000.usb  bind         module       uevent       unbind
root@OpenWrt:/sys/bus/platform/drivers/dwc2# echo 1500000.usb > unbind=20
[  306.997591] 8<--- cut here ---
[  306.997614] Unable to handle kernel NULL pointer dereference at virtual=
=20
address 00000001 when read
[  306.997626] [00000001] *pgd=3D21ca4835, *pte=3D00000000, *ppte=3D00000000
[  306.997656] Internal error: Oops: 17 [#1] ARM

With your patch:
root@OpenWrt:/sys/bus/platform/drivers/zx297520v3-power-domain# echo=20
zx297520v3-
socsys-power.4.auto > unbind=20
[  561.127383] nfs: server 192.168.5.4 not responding, still trying
[  561.127607] nfs: server 192.168.5.4 not responding, still trying
[  579.367333] nfs: server 192.168.5.4 not responding, still trying

The device chain gets unwound correctly: USB gets unbound, then the pm doma=
in=20
driver, and genpd_remove doesn't complain.

The device de facto crashes because I booted it via nfsroot through the USB=
=20
network connection. But the pmdomain provider/consumer relation worked=20
correctly.

Cheers,
Stefan

--nextPartWn3SnbMFQDC1_4AzPs3wKQ
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part.
Content-Transfer-Encoding: 7Bit

-----BEGIN PGP SIGNATURE-----

iQJPBAABCAA5FiEEQxb0tqoFWyeVMl1sPRO8yFRPGiIFAmsq330bFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMiwyAAoJED0TvMhUTxoiMQ0P/A5OwWXl3u8GZg57WQc1
paiQAzNd9mb7LGSTEIda4IEsAAzw6CoQxMPoaP/3aYOB7aetwQFkh3CNIkja+4k9
Y+rY0AUq7/onoYYg3ODAeR8j7dqiuYFmnt0O+qc4qfyaztekARPkN66ExMsz+04h
vbr3Qq2ty/MOWFrGbv/Uu16mudLxD2cWLAzsvqiX03Jh8XLHRJnQq73dTJ/kZakq
dyyIgWnx58wgA+PBeZOJpa7kR2N7IrumHgYYhbxcM0uiW6JIuG8zu/7yH4lzWxKJ
rUzctb55Ucbugy8p5bXrmTTlrXmr+yeEuH+Pv491hqS0jWkIPBMGhTOGnaQ2AtuT
8YRLSozPTPSVOBAk00LSP2z4QRD1OEibgapAmc2R8wEVCYtbVtD7VUq2LERgXWBI
Qv/vY7cBvnpJTguz3Vv0HUJpmNWAXQYSjJlBNr8Wndir0mMDMLgbq7e3VThG2y/m
7cCSjM8Tx6/l/5G3LF8omPWuK0UuSDk2mnukWzhZKVeJYq8l4KqqNoE7BedOMo7/
9YcGr36+zVZ9wshvhchtLXKjGHSZ7b1h48WX61o+CaptmaNjUP+TR2zcG9G1E8Vt
/gt/VosjxqjsUqH3dxbl5rpeNjrHYZRqDXrP3gKGM5U3zE2jg9PXQLPzsL4ZEIHs
bTNCb8g+cSywaXhapiwDPwe4
=61/R
-----END PGP SIGNATURE-----

--nextPartWn3SnbMFQDC1_4AzPs3wKQ--



