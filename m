Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796195213;
	b=JuwPptZw4y/KoNlCNfetaWHSUcXHRyHq92M/bQudbKirJQaNNsqjJDsT76PUPTQVPPJs
	 EKwGE+V11PCtbOVaJ9dnnYfJSQeGoGDW0LoCpz/559QUXAFICxH4yOZf+jPKoI4vtlu6m
	 7sDty03SMuhmpUZ6qddXj0rilzsvRuHOEaM+7XDrL+6ChD6WhzA/+T0i2XNJfmBzkRW3p
	 h9igRejznKMRJmDhNP0JZo1x0VlW/d0o72d/S8H7UVJbNU2tmKq+1lpLUVSedqLjkmnRk
	 bhKVPmc6c9sd+OeK7IsRt21IyxOJjSySUJtkVrcqjeKvmvra9r8vPkz9VOXqcXrU5Vw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796195213;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=KTwzfNo4budaix/NxBTg9lOdMY/eQhHMHVmYkqiNOLs=;
	b=SVh1rEG2MnWGJpXM+0hi8QZ8b4ar9lwTG3MxECo+s/p+p6E/jrzVP1JESbOO4Z143Krz
	 QrIyh5YeWv1MEHt1myVC2SZ7nuOT+wCRa6x+SFwxoH/BweTcDw+vChltnM74cKh1W+SnD
	 u5TMnwI619B5Udpu/Fw/9zztbPZVljWICsBkaEtdEp0tCEnUPiCWjj55rHLTTbZRFTAF4
	 ysfO+EgBoc/gP06HG4dcjclOKAhAQmPJpL6r/OIBpYlW8im2NZHS3FQRqLUwGQY0rEVNQ
	 EAyZCZ8FZO1+ooH1JBj4DcM8/uQXu9yBIVzbZ4aowVQKa2pENFDVLXPgpx2QCcmQsYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L7jHtUx9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14D37606A323
	for <spacemit@lists.linux.dev>; Wed,  2 Dec 2026 07:06:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14D37606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L7jHtUx9
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5786e099cso13129855c88.0
        for <spacemit@lists.linux.dev>; Tue, 01 Dec 2026 23:06:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796195212; cv=none;
        d=google.com; s=arc-20260327;
        b=K18UWqkZabZ5fLSMwr8LQ1c1E6Q9K8m9GHR9PKidreYGuQ4gI6+oETRi27uynsgbXf
         SzcBwHq2wDCpmgpd9DMnjQHTAAz1RnvHrmXWwbWtHgsZABsvEQNoDNyA0AEl2DfVw52f
         KaAJn3MH7yuim9ZXzRhXQeAOsTNl/MDWio/niqzeXGlZcCQxZgC2gDk9SipBI6W/fVMJ
         HPFnzw50JWlDDK5QVe6U+N/ZzQkjQQ/FSVSZw4E8hVr6j3xRlwTB/dE4I0HUKD9k3Sai
         OT4l1BsFvoI1GQP3/HrZ+xXiGcUHNn3HG/d+eNApTV9EPj6zIDSGzPBiS0Mg+rSHJLsM
         bjUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=KTwzfNo4budaix/NxBTg9lOdMY/eQhHMHVmYkqiNOLs=;
        fh=Wn9wIWxjQlGLt3c6O0RNT29J9kjkvsHthv6au2eohrg=;
        b=IUiWO+gDNxrTOKPsFdlXKLCjhhL8WmMBcADa0WUu3EjDfmwbxaghq2cELDuA0GMlsj
         Lr923Dt8QSkzolde6/pAUJQtp786ppP643BzU6WcbF635tLkCf8KGWCisatex2NeFQuX
         q2+ob+0jUlypRhKwqgU84mYrqoyOa29OMXoJ3ox5+iVXvKpQIU3TTbH0lJsS8JNxzEqx
         gaZXtvwwfhyyocNCoUdGaBJSCiyJD4Cems5bPj8BBa8xS5TfRAeOXT3w34guljCppOK4
         gsd8dEhZXEvW7GQ5cFd/QmxQow5FL10NGQk8Fzqk33X7f+ctEaz7Ti8sRwJPQT0SctVl
         Y90g==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796195212; x=1796800012; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KTwzfNo4budaix/NxBTg9lOdMY/eQhHMHVmYkqiNOLs=;
        b=L7jHtUx9QQ9GpvekOG+W5eiN3opkTZuPkVFgGiBppFzWTGAh+ZwAwItDW7Ubvb+W0w
         bnoJdgn1ZTnYLydfmnXCD9+RQjPvtm9ESAYlb/4spzS8It3FFBsSHYI6dxNs8AHnOZ7L
         YFVEeec20HVVa7DUomJSX8sxU36VNykv61NVuvCfIFXPYHiHdMymk9N4GPhYHXXBIiXQ
         boPmUG4whCphD4fbAFNIW+ntW6rx7JSG9tOR3q7kQK/IAKp+1q5LOjighis5L0ZG32yI
         gxPcEKcuqOC9N1YVE/ZhYbcIdhCxPxvMLQiuv/7MLirgRFH3HdCDUGw8S/UYmzRGOxAr
         bpWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796195212; x=1796800012;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KTwzfNo4budaix/NxBTg9lOdMY/eQhHMHVmYkqiNOLs=;
        b=0ak4pUtLLnx/1VH+rqs7JFjBflj/hg+Hpyt/sJ8GDaQczT0RYgY2i+svUvuNecgxG+
         tFKm8kDfjAEDprzs+zxy/grjhpdOJ0oMM4EnMcxOAhCx3dG/lECun6QyPfUts+4800ya
         33dWr5JVMfo6r8HqyywEcQTVTShyxSJmTKp6zIo/KeVWDfXhsJ/OC6wPoUXvYqtJGAaB
         B4mXtbaBJ1z9LExUb4hCLsqzbpK5bMCL2tMMOxQN06VRUEPCXYmZSn3dHb6456oGWlMF
         8N4CQ6anOYr2+j5cCTtnm7VbXHIHr/yu5Muadqc1AOFpUJX88TuCft11Ke8N2ACDelC7
         WQ1A==
X-Forwarded-Encrypted: i=1; AL+hErF0LfzbHZGHL/I5gEe67Pd8arXr/8Jgf0Hr1wE6TmMP4wQBHg/YXkgO9JhPpJeLoq5jZgbUFiAhXQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z/Zrz4NQAOuxQtWVVl95Ph8Aj/+2kUFR6fqrebfSEtC+qWEMrff
	kAkOM0ahbKirVRQ3D0p5hYME+6yoM3XsxZpuezzGYkyY+CKgQg7gQlhUUO7QPkaM1IrKBPm1aya
	aACUNyzQVjbM0VajT1aWkLhksn5U0JzY=
X-Gm-Gg: AZFdTZd6Od88NcPNM/8UM2xywYejvlQKRvwvKLUID8lH6LPmyyPJoOq6743SLyV8Erj
	/lcIU+m/d32dllbeVkMY0F3f6o9FmxYW8LSvw8LLI7tGQKYtmdJsSvQ+JXYKQ+JEbbb1ab1YffH
	kLkwfdnvKeD3n5TqGvAzte0q0/O+3pboXgce5j8IBWfKONBwkSwt918QfTlo5nzO+Homcn/vU1I
	ZTZDTeudK9JHJGPyjlOEpRvo56Viwk1Y5SowU98OyU3VT1R3chaAyfNV40vX9+EQhzLva1XExYC
	YxwuTnm/Q75xnbp+B6d7b3Sd8HcVvBu8Stv3B/SRGHSbk1kVRQenQsWBOSaI00McYvMcrJXV9un
	t7BO1yGs3vqw70nYHN0zua6TYTiH+ZQQ5QKk=
X-Received: by 2002:a05:701b:42d4:20b0:1b5:43d8:b82a with SMTP id
 a92af1059eb24-1b55689e7b7mr37464637c88.9.1796195211350; Tue, 01 Dec 2026
 23:06:51 -0800 (PST)
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261123-fix-bpf3-eeprom-v1-1-df8cce6ef2b5@gmail.com> <20261202064313-GKA94693@kernel.org>
In-Reply-To: <20261202064313-GKA94693@kernel.org>
From: Zixian Zeng <sycamoremoon376@gmail.com>
Date: Wed, 2 Dec 2026 15:06:39 +0800
X-Gm-Features: Aa3M54rcxf3VO91Q510yDl5IueJk_DfQUPPrktH6Fsp7NAIQ4wR5OWsv1N4JyFs
Message-ID: <CAKyUbwWLm=0-e7HatfeXx9Chbbuk=9K-PMCDzcm-x3Gmyr1XBQ@mail.gmail.com>
Subject: Re: [PATCH] riscv: dts: spacemit: k1: fix the EEPROM page size
To: Yixun Lan <dlan@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Aurelien Jarno <aurelien@aurel32.net>, 
	Vivian Wang <wangruikang@iscas.ac.cn>, Junhui Liu <junhui.liu@pigmoral.tech>, 
	Michael Opdenacker <michael.opdenacker@rootcommit.com>, devicetree@vger.kernel.org, 
	linux-riscv@lists.infradead.org, spacemit@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Yixun,

On Wed, Dec 2, 2026 at 2:43=E2=80=AFPM Yixun Lan <dlan@kernel.org> wrote:
>
> Hi Zixian,
>
> On 12:41 Mon 23 Nov     , Zixian Zeng wrote:
> > The bananapi-f3 carries an AT24C02 compatible EEPROM GT24C02B [1]:
> > 256 bytes with an 8-byte write page, which can be found in schematic[2]=
.
> > The device tree declares pagesize =3D <16>, which does not match the
> > eeprom chip datasheet which declares pagesize 8 bytes.
> > EEPROM pagesize of k1-bananapi-cm6-io[3] and k1-orangepi-rv2[4] changed
> > together, based on the chip model shown in the schematic diagram.
> >
> > The TLV EEPROM on this board holds the base MAC address and the MAC cou=
nt,
> > so a corrupted write leaves both Ethernet ports without a MAC address,
> > which is how this was found.
> >
> > Link: https://www.giantec-semi.com/uploads/20230414/GT24C02B.pdf [1]
> > Link: https://drive.google.com/file/d/19iLJ5xnCB_oK8VeQjkPGjzAn39WYyylv=
/view?usp=3Dsharing [2]
> > Link: https://pan.baidu.com/s/13UTY_qM4gGuVxsZ9U7_Xpw?pwd=3D8888 [3]
> > Link: https://drive.google.com/drive/folders/1pcI_U0C3VJKTCg8A1zj08CwNb=
ohnONSR?usp=3Dsharing [4]
> ..
> > Fixes: bfce75e2345f ("riscv: dts: spacemit: add 24c02 eeprom on BPI-F3"=
)
> > Fixes: 46a8c01700ac ("riscv: dts: spacemit: k1: Add Banana Pi BPI-CM6 I=
O board")
> > Fixes: ac436e6879f5 ("riscv: dts: spacemit: enable onboard eeprom for O=
rangePi")
>
> Can you split the patch and have each Fixes tag applied to its own board =
dts?
> then, it would be more easy for stable tree to pick the patch independent=
ly

Sure, thanks for pointing that, I'll split it in v2.

Best regards,
Zixian

> --
> Yixun Lan (dlan)
