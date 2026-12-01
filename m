Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796093026;
	b=mzzsqi2lIoqHopGEbRGmwPMDeXf4Ac9GxVAzpdEpD9THLLX4S+xju766mtWwFBzELCIQ
	 K2z6dwZKmtQm9SQKoGskJPl6WH1IZ7XRQzWhJIsJ6ernDSt+TJYSziUMgxqeoW2dId/Qu
	 wxjCOES4qtU2rKwNJ3zFGN7KuZzYGVhaLiwRKLg78PV+2s2oqVc8OXAa55srxlE3/gYMt
	 UE3jIw9XRIuzU8ZFQ3DTNwylly4g0H19Jm8EesXCZHxtFrKCxa5LQUD3R3HAB45h1JYjM
	 ZBcoCnihapEF7+yaLSZNUB2jjuNdKets8j39EbVrTu8Svirp6iieo5R2bARcatSiw/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796093026;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=R4S06EuehDcgUGdCPDUxXvi5to4OIoRyq1HD8ROmoL0=;
	b=AU7myVKrVNqqtvy71Ej9pPTuKw/VyAP0oauA8sBh/MWN7pQwLr3FFQca05lylAYcBN4a
	 fJOa9TwAGztxSRaPmJPT+Jksh7qRZPbv7tbAtqo2eqFgJdFmbAWvRiStO6TIN5nT3D1Bo
	 Aa86vCehLepafnw/7YBA4FHL+cePTYnfY+AZfEBHMbfbgCs7DZDWtN4i7hF1KGBh1Kvdw
	 cZmz64gzt1glUNv369WC6V/vpsKtbLI3Y7uo94OpzGHBV4R9gtaoq9F2+3R3M87Bp5OT1
	 n9sxFGvW3pwfBMHrHWug9PE72wX0gC1mJ/WcKIb2/vSO0MB/4CX7D6PCRkZ62kW+Olw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GOeRvTO6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DEC6606A320
	for <spacemit@lists.linux.dev>; Tue,  1 Dec 2026 02:43:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DEC6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GOeRvTO6
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5786e099cso11191604c88.0
        for <spacemit@lists.linux.dev>; Mon, 30 Nov 2026 18:43:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796093025; cv=none;
        d=google.com; s=arc-20260327;
        b=HMQ/wbYlx7UOwNm5yexOXsTPWnPPV1inQO+UWPPuKITUcrtsP2pd6D5uJNJqCDBSWP
         zNW3eGcfzd8C834T0q065hfdhOnM+ZXj1eJpvP1TeREVMNK5RNBkLasd4eA3r6iC8ilQ
         TmAK2mmXd8dC6QNaNKYimq9xLqOJm0zoI4SIEisPB62HmYjMEkk6Va4lBf6TroBAKP51
         9Us4l9FNmmhWymgbVRcfr0sE7BJB64mGMHHUvSPQYX/7Ry7ityCW1jYPXQ9ufKh/tjge
         j9eVIqb4KkjS40Re9gV565K3PQLaxGnmfH9QUw3mFtuBu2BJu7nNnAQD+19mAZk5f3Id
         CQRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=R4S06EuehDcgUGdCPDUxXvi5to4OIoRyq1HD8ROmoL0=;
        fh=XKC+ARRhplsmTLjtS+CZBdDEugmRNMQg4rOHIxdW+GI=;
        b=iI2zRUaJXgWg2QxJVTREjQ+0mRr+ms42rpg5TfJpsLhRVX4zV+3heo6u2Ip3WJaW5d
         pDSOcnJND4aCVaDVThPhCk9F2ec6g0IVq2wHenGmsnMZ6m9/2CYQYo2qi2mF52HY0PMF
         jhtN5LFxS6gkorH+HXf8PyvRgMesycWYlw0py4KdorpYKfLvJNNDQGvsZAbaioTj2NPh
         2ie4LPS1qRY4uzHW4XdOExWgucM3a62r7TzkE+5gb38HoTrBUQ599l/7JBqObwicI+XQ
         h3OXVDXjTiQdutSfZELdPyZecs5sGozxJeklve/lVaGiPk3hiSSS7tWBUi+ANYn3ZgF8
         M9ww==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796093025; x=1796697825; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=R4S06EuehDcgUGdCPDUxXvi5to4OIoRyq1HD8ROmoL0=;
        b=GOeRvTO6tLuBYk9NjWkBWfYrDW1fohnEP6YxmEq8ew0Ua8TTq7Wa+rSo+4VXHYpndL
         HJwP9Ntmra0ZeRS17+L96oO78hNsJmEQ4+oSAu1jckHapzn0Y4iocdc0NRQvDkMWP26f
         jowT3JlJP/sLL7aOWUZ8qF0ghCe/MECZED4+az7VA208FGCElMgQpbtdEQx3/IcaFqb8
         LSqzPzx0vuqUyXHwPiNL53nR88Db7WXTt4D9TFENkPgNYuq8QDlItREgVFiguz0JEqYp
         qfTR9RiM1iv49bWy3VPUAIWnqQdmhXmpoJmc8yqQp6gq2IfhKsIirT8g2WF9yTfSVtVv
         +HCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796093025; x=1796697825;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R4S06EuehDcgUGdCPDUxXvi5to4OIoRyq1HD8ROmoL0=;
        b=mCi5WE7/OIBVU0vNczlD4d3wuKdDhGcPUQRkVqBMtjN8KmETmTXZmSPnMg19jlqMTm
         IVIIcBW9BXGLttdX+GjxQluwuzPU0aWnDdDS0oJQd9If77p2ujarh2gSzNVdMaILAs5X
         0KbqSf3e3h2un9WC2KRMYF+l/z3aYtdq+KrGqrfrSLEuJwXPe4q96NsXRM3ZY/lJqfaK
         9KnJoKaQSLa+hS3+3BR31fFbdFfv3UEBNmPDuCUakPaFODvoh7yhCWqtm9BvJs07yI2E
         p8BsQZ+fFnNDBJ6Mh045ORJCCHISqp7gQxFA6ODJN+Yfla4jGQnoR+63RA3PlrXLwnS4
         orbw==
X-Forwarded-Encrypted: i=1; AL+hErGVz7omDhP2VqhEkdOlGywZZvZn8WHObJK0M5WKAkHCB/kKSIblka047JWpbq/ZH/gq7af0TTel7w==@lists.linux.dev
X-Gm-Message-State: APuU4Z8Wh397B1bu9w7582/NydA1SfaRdWAxtJj3MW4wS0IQCIAfMKA9
	Qr7Shh7rmJXJ3trhXgjSkcbghXnJYqwwgYYWy99bhayUXMHiagwDppAyDsvtbEavlkHuEcNkwlR
	tuH6d1CwP6EpLleGtSdKXuxpH9nTGSwE=
X-Gm-Gg: AZFdTZd72RDVOZT6jvDA16M44bZJFqvz6dKsiSpSmYd6DhHv1SyP7GNO1k4dJIzTUk2
	WBha14n9RAQ+lCL6nQHP8ME/g1FcU8qvcWm3Cvyu8gDGxZYcAiZ6iU/z+AZ5UHrAGMonziXxu8W
	mDdQtyP0+9/l9BeBIvzSPSc9tsmwjmtHCJTJ27/QwABcpgxnJixurLGK3y3PbiAafbb8LCtn7m8
	ceB/VfSTdhwLSZ/qBlCupPliJLlYsYhB4crrO8tZpK7p16F3HfYRQ21FB1wIGHYUnJHbw6cKTnt
	lzMLlEvfAmorZnQfRg0DTTLk5ZmQPIuOUBDnb6ctYWpgB45/EyMkyNVmj2w/Y6wmC35XH/yw1lW
	j0HS9kQ4WJkPx9qiAHxTWTqi/lP7VLG8s+ZA=
X-Received: by 2002:a05:701b:291b:b0:1b5:3878:a9d2 with SMTP id
 a92af1059eb24-1b5568e950amr29158549c88.20.1796093023368; Mon, 30 Nov 2026
 18:43:43 -0800 (PST)
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261123-fix-bpf3-eeprom-v1-1-df8cce6ef2b5@gmail.com> <DN89FVSURM42.1ZYQK1K2T0CAN@pigmoral.tech>
In-Reply-To: <DN89FVSURM42.1ZYQK1K2T0CAN@pigmoral.tech>
From: Zixian Zeng <sycamoremoon376@gmail.com>
Date: Tue, 1 Dec 2026 10:43:30 +0800
X-Gm-Features: Aa3M54pGPmcUWivSlHOnkLk8_GU4NEIvXfAO5UfcUMlAb8PEsCayltL5JZv8lEY
Message-ID: <CAKyUbwWZbbecQwqVO4u_m2zjrDXxuRjNjj-5d9bKjTUubATwGA@mail.gmail.com>
Subject: Re: [PATCH] riscv: dts: spacemit: k1: fix the EEPROM page size
To: Junhui Liu <junhui.liu@pigmoral.tech>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Aurelien Jarno <aurelien@aurel32.net>, 
	Vivian Wang <wangruikang@iscas.ac.cn>, 
	Michael Opdenacker <michael.opdenacker@rootcommit.com>, devicetree@vger.kernel.org, 
	linux-riscv@lists.infradead.org, spacemit@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Junhui,

On Mon, Nov 30, 2026 at 12:29=E2=80=AFPM Junhui Liu <junhui.liu@pigmoral.te=
ch> wrote:
>
> Hi Zixian,
>
> On Mon Nov 23, 2026 at 12:41 PM CST, Zixian Zeng wrote:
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
> > Fixes: bfce75e2345f ("riscv: dts: spacemit: add 24c02 eeprom on BPI-F3"=
)
> > Fixes: 46a8c01700ac ("riscv: dts: spacemit: k1: Add Banana Pi BPI-CM6 I=
O board")
> > Fixes: ac436e6879f5 ("riscv: dts: spacemit: enable onboard eeprom for O=
rangePi")
> > Signed-off-by: Zixian Zeng <sycamoremoon376@gmail.com>
> > ---
> > A TLV write through u-boot's i2c_eeprom driver scrambled the EEPROM
> > contents and left both ports without a MAC address on bananapi-f3.
> > I checked boards schematic and eeprom chip datasheet of bananapi-f3,
> > whose links can be found in commit message. After changing pagesize
> > to 8, TLV write and read works as expected.
> >
> > Other k1 boards which includes k1-bananapi-cm6-io and k1-orangepi-rv2
> > changed together. However, I don=E2=80=99t have these two board. Be gra=
teful
> > if someone could test it. Schematic of k1-orangepi-r2s not found,
> > so keep it as it is, but true knowledge comes from practice.
> > ---
> >  arch/riscv/boot/dts/spacemit/k1-bananapi-cm6-io.dts | 2 +-
> >  arch/riscv/boot/dts/spacemit/k1-bananapi-f3.dts     | 2 +-
> >  arch/riscv/boot/dts/spacemit/k1-orangepi-rv2.dts    | 2 +-
> >  3 files changed, 3 insertions(+), 3 deletions(-)
> >
> > diff --git a/arch/riscv/boot/dts/spacemit/k1-bananapi-cm6-io.dts b/arch=
/riscv/boot/dts/spacemit/k1-bananapi-cm6-io.dts
> > index 2c2d78aee98a..23a1323df30d 100644
> > --- a/arch/riscv/boot/dts/spacemit/k1-bananapi-cm6-io.dts
> > +++ b/arch/riscv/boot/dts/spacemit/k1-bananapi-cm6-io.dts
> > @@ -101,7 +101,7 @@ eeprom@54 {
> >               compatible =3D "atmel,24c08";
> >               reg =3D <0x54>;
> >               vcc-supply =3D <&buck3_1v8>;
> > -             pagesize =3D <16>;
> > +             pagesize =3D <8>;
> >               size =3D <1024>;
> >       };
> >  };
>
> The Banana Pi CM6 has two EEPROMs: eeprom@50 on the core board and
> eeprom@54 on the IO board. I checked the schematic, the EEPROM on the
> core board should have pagesize =3D <8>, while the EEPROM on the IO board
> should have pagesize =3D <16>. My actual write/read tests also confirmed
> this.
>
> Therefore, the CM6 change should belong to k1-bananapi-cm6.dtsi, not
> k1-bananapi-cm6-io.dts.
>
> Best regards,
> Junhui Liu

Thanks for your testing and correcting. I'll fix this in the next revision.

Best regards,
Zixian
