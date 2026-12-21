Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797859611;
	b=XwzfrqYMyCTzg+cNqeqcoqAMLrBx/2Z5HZo3ps2+eioQXTrprrIMVC8HP1K3m07TJNag
	 r0Z2kqXmtAJMytOB3Z6iTNPJFwGFLHs2b62sSNMpwhiZdctqO7PoRj/dmgbXA/O8M/9RK
	 72rFIblsdgpAiEmAgRGELk+iuy4YqY2h6jtwHsVZJsvMgIBtlfWHs6hp6Jt1sCgOUR8Uy
	 jfK3hPBYOxNmPQz9p/p0J79wNk3dATajNCy/m2dWCTNUWoNiCkAukULopuUIcf8c/oRF/
	 AScEnJMTaQOCefbuby3OVuISp/+ONnSkA93JvvsYK0r0uyJ+UitusefpPpSzofVd78g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=v8ZhdUxSNbj2ye8rLXC0il7S3YVjBHRQoVwHw0g+IKA=;
	b=RjsArbmvydpZHdbhSKL6wxGUP56SCj0TJUi6ej9gzxb4kUxjJUTlC6hVUKl6+LvJxOkT
	 PQRsCeXHSePS+d2qcivLiuzCxpp/Blklt5PokHu78+5nsoG2GEQ5im6g97GbMwmXgOW0k
	 DjXZ8U0RSiVfu7Nz71Ht31aOZEvpknrQXT+axwenje2D8nWTIyyubEC/gcDkqJjjk9Jsx
	 GEUg8/4djxcwUsHbdl1ni5Kjb21C4GphugtKpNkinVD0OdGKAlu8s8BXqM7JuWqvi49tN
	 SLtRgKpyU1VmyOmXSfUmZjKQlYNBQeUIgy/IdyyOlOWm3bN0KV3k7MfNknG95cR+5Jg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JzcVK2jG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41FD2606A31A
	for <spacemit@lists.linux.dev>; Mon, 21 Dec 2026 13:26:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41FD2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JzcVK2jG
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c56e8381bbso114425e87.1
        for <spacemit@lists.linux.dev>; Mon, 21 Dec 2026 05:26:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797859608; cv=none;
        d=google.com; s=arc-20260327;
        b=DvSKIZb4hWgA2fY+dVEhdAQdu02Cbt+ceCFqEADQCRb9VQj6A47e78G246tDE/zHGh
         Kp8pln3Lsyz1Jn2NXQn0kT6+peosE1BPlrZSIwcth71Tt4hGZe1e3bZ460PGkqhqTpW1
         53fdq0jVSrbqEU+I/agHhmlKYoJ2lcK1qO3G2+Hm6krtG4hCgKKfiPX6XytXXOan70iP
         SV9fC3PvPZnzevRre2s6p7o8wrYXiLqgIP97ftJ4XsQI+QgZaPF+MetFTvU6g6idgH8w
         h5cV6s2eQ2efy5yGnjULsG1KAX67C8OjiwgExV4Y72BI7lZxVq+NnXlcBACIIHfpqguB
         DMMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=v8ZhdUxSNbj2ye8rLXC0il7S3YVjBHRQoVwHw0g+IKA=;
        fh=/rlyKHa2J2GOSjCsVku5z334l6vNUJt56vZWH9L+tug=;
        b=nXEOXsVUNgLGOj8SnVxD1YIgjR1LTP7h8eoYW56SHSwSiwrwYLAIPYQhNKr+YcfDrP
         NIcHA/bCKDKM96vSekbb2wyZ4RoLxljWJfUqAYnfKDQ8OtHe7KH196JwjUBo9Y9ErbzK
         Be5GWzjVbuzvJ2nbDtamh00SyhMx9fbxiBu+tHjc7lWqUqDI+ARgRxVrR8qkHcxFJ7B1
         lx+g+PeyeWOCVhBnCEkJVuDQcFnj1h9Un7eDnw1LYgLthkeJ/rpddFaalqexvZYJkQqX
         0nvoJtDSBTIY6raf0stCkdVlewV72Sztt35ag1Qfh5buFbxkqHTUVFzErfElWHzBCTHT
         N6YA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797859608; x=1798464408; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=v8ZhdUxSNbj2ye8rLXC0il7S3YVjBHRQoVwHw0g+IKA=;
        b=JzcVK2jG3vdMwPEONUGrStaU51Nj/wskOwg5XqQbPn8DBKw/9EofGj+leKtBgMQ44q
         bNVU2ya3pTkI12owwjw5AIaZ0BkJgS/PAKaCx2zPdM3waOKAzLHqrgWQxks8AZmrASjS
         8lnqQ9zjRIunvWmWJE4L8C9ryv9SVUUHccXNL8DRL5AMzcWRMZzGNxm6HUzi+rOn+he0
         ep0IO8ORAYbwhcMl6ZLk/kj13lbOSnZyf6w+LDTcR/iDqGz1npXpxgUkrrzuQBO9FT0u
         UfPfM6kYXYnzw11e/TbXpsrBg+ea3s0lrBfdWQ0BUo3KHNehP6mBlsj+8BdcO7SnglXG
         PStw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797859608; x=1798464408;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v8ZhdUxSNbj2ye8rLXC0il7S3YVjBHRQoVwHw0g+IKA=;
        b=N7B0QhYBtrR+YLHv7TOwMNPSRuZQwgjSucyWtTalG6W6mLqawvuJgDsMDpIMJM3cFb
         O2yiUp7lfDiMrRkHRAOGk1ad6zxzzkASJKCIit+VfIFHd+FZdxiRlEjb1PO5VN9EVBid
         FJvuqFU8METm8M+nJniimZzRTJ2Cc5kViPpfpepphwPY9jFJd0jIEQqTIPDgX/+5K2u5
         y3W3rcUDq6XpEZeUIpg/SOSjll05MXihwxCKkZnfh5cQzIR0c/DFfiXrY4V9tUcMLpp+
         dQ+ZFhNfP1C42VSo+tXRC5U3udd6MO10BK+tDmEuatJ3Iah3xYIUsk/8r0gDfhO0eAVq
         1S/g==
X-Forwarded-Encrypted: i=1; AL+hErF7CLgptGfXRfLnnMKjkK4uqvha7J3nGj6og4cyjlpROTwubBj5qpUsnM36nAOgxqtCOW5bYfL3tA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEi0Ip4C0Yx2T+H+nV1Bhgxtm/ozfopmqZsFCKZmTwOSzn0M1Yn
	btBaIyoKpl6n49Du5q823yLaHh3PUeTobmQqRxDidMvTVrIcDTN2pk8ZowUvVJHEzsEn4IV5Q+i
	EjGcWjV6xqhJpu5IlcrapQ5gNkfW7bCM=
X-Gm-Gg: AZFdTZcwmS8TkyQF8WBJqRCcZ4OWfQQU22AEb6Xus/pIJC51GXX+zhlEmKMSXLaa0c0
	6fkOnhZhCD/bJ5r+cGazI6jWGIBwnCLNvfNeKidbnpYuuZ/KCvqM+QlOrjkrfn4XW2aO0p9gS+O
	KJV9w92RhBKD6KnpdjRoJdU56T0oQXbYjVlEzG9RuFAr6C5TKI8NGyfKgM4so/pCxWIAeKkvYxD
	rE0yzJRvPcOQ1T57aWCoKphULC+5QeZpwbE5jn7VmSM5hPfOM9+VPzjbZmIvwmgBbytdlS5qsMn
	Qaic1X2J/T4LBR44zCaaWB//zIfcFZr+7Ubbw9jlJnbfeZeoJbVdSLFaYMT1BVTbfUjRhfNLfy9
	Z8G3qn1d/hJ+yAABilfllLxJV5lVBQZHGFcqECdHzyyEAo3Dnn8k31nu5V6z0wYHc4BLnF5/euG
	soMKWEMTdH0crcVnrQ
X-Received: by 2002:a05:6512:2306:b0:5c5:827c:5e4d with SMTP id
 2adb3069b0e04-5c5827c6061mr1160285e87.38.1797859608078; Mon, 21 Dec 2026
 05:26:48 -0800 (PST)
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261221-k3-flexcan-v2-0-1fbf9acd43e6@gmail.com>
 <20261221-k3-flexcan-v2-3-1fbf9acd43e6@gmail.com> <20261221105315-GKA342804@kernel.org>
In-Reply-To: <20261221105315-GKA342804@kernel.org>
From: shun peng <pengshun2007@gmail.com>
Date: Mon, 21 Dec 2026 21:26:10 +0800
X-Gm-Features: Aa3M54pWs9VJw4FbRvSHHT-xlWBq1oTzS68R1u3duhi6McTdrcZ1Eb-L_Dcxm5k
Message-ID: <CAAYdFTckfJZfJuduRduNd+iZ9qB9ePZc+XvSVQDFKFiJkGe-AQ@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] riscv: dts: spacemit: k3: Describe the five AP CAN controllers
To: Yixun Lan <dlan@kernel.org>
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, Vincent Mailhol <mailhol@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, linux-can@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, Liu Changjie <liucj1228@outlook.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Yixun,

> Could you clarify the actual reason behind to choose clock source 0,
> or what the register bit FLEXCAN_CTRL_CLK_SRC means for SpacemiT IP?

I did some experiments on CAN0 to check this:

I switched the functional clock between 20, 40 and 80 MHz and tested
both CLKSRC settings, keeping the same number of clock cycles per
nominal bit. I also verified the CLKSRC bit by reading back CTRL1.

The FlexCAN TIMER counted at approximately 250 kHz, 500 kHz and
1 MHz respectively with either setting.

I also removed fsl,clk-source from the live DT and verified that
Classical CAN, CAN FD and CAN FD with BRS all passed internal
loopback with the driver's default clock source.

I haven't confirmed how the two inputs are wired internally, but
I couldn't find a reason to override the default. I'll drop
fsl,clk-source in v3.

> No need to repeat above, I think it's a default policy that to have
> device status set as disabled, then enable at board DT level.

Sure, I'll drop that paragraph too.

Thanks,
Peng Shun

On Mon, Dec 21, 2026 at 6:53=E2=80=AFPM Yixun Lan <dlan@kernel.org> wrote:
>
> Hi Peng,
>
> On 16:35 Mon 21 Dec     , Peng Shun via B4 Relay wrote:
> > From: Peng Shun <pengshun2007@gmail.com>
> >
> > Add the five FlexCAN controllers in the application processor
> > domain. Each has a 16 KiB register window, an APB bus clock, a
> > functional clock and an APBC reset.
> >
> ..
> > Select protocol clock source 0 as in the vendor device tree. The
> > driver defaults to source 1 if the property is absent. Leave the
> > functional clock rate unchanged and use the INT0 interrupt for
> > each controller, matching the vendor configuration.
> >
> Could you clarify the actual reason behind to choose clock source 0,
> or what the register bit FLEXCAN_CTRL_CLK_SRC means for SpacemiT IP?
> Not we do like this but copy from vendor.
>
> > Keep the nodes disabled so boards can enable the controllers they
> > route to a transceiver.
> >
> No need to repeat above, I think it's a default policy that to have
> device status set as disabled, then enable at board DT level.
>
> > Signed-off-by: Peng Shun <pengshun2007@gmail.com>
> > ---
> >  arch/riscv/boot/dts/spacemit/k3.dtsi | 60 ++++++++++++++++++++++++++++=
++++++++
> >  1 file changed, 60 insertions(+)
> >
> > diff --git a/arch/riscv/boot/dts/spacemit/k3.dtsi b/arch/riscv/boot/dts=
/spacemit/k3.dtsi
> > index e89d2cc5ca8c..716c7515d777 100644
> > --- a/arch/riscv/boot/dts/spacemit/k3.dtsi
> > +++ b/arch/riscv/boot/dts/spacemit/k3.dtsi
> > @@ -1276,6 +1276,66 @@
> >                       status =3D "disabled";
> >               };
> >
> > +             can0: can@d4028000 {
> > +                     compatible =3D "spacemit,k3-flexcan", "spacemit,k=
1-flexcan";
> > +                     reg =3D <0x0 0xd4028000 0x0 0x4000>;
> > +                     clocks =3D <&syscon_apbc CLK_APBC_CAN0_BUS>,
> > +                              <&syscon_apbc CLK_APBC_CAN0>;
> > +                     clock-names =3D "ipg", "per";
> > +                     resets =3D <&syscon_apbc RESET_APBC_CAN0>;
> > +                     interrupts =3D <161 IRQ_TYPE_LEVEL_HIGH>;
> > +                     fsl,clk-source =3D /bits/ 8 <0>;
> > +                     status =3D "disabled";
> > +             };
> > +
> > +             can1: can@d402c000 {
> > +                     compatible =3D "spacemit,k3-flexcan", "spacemit,k=
1-flexcan";
> > +                     reg =3D <0x0 0xd402c000 0x0 0x4000>;
> > +                     clocks =3D <&syscon_apbc CLK_APBC_CAN1_BUS>,
> > +                              <&syscon_apbc CLK_APBC_CAN1>;
> > +                     clock-names =3D "ipg", "per";
> > +                     resets =3D <&syscon_apbc RESET_APBC_CAN1>;
> > +                     interrupts =3D <163 IRQ_TYPE_LEVEL_HIGH>;
> > +                     fsl,clk-source =3D /bits/ 8 <0>;
> > +                     status =3D "disabled";
> > +             };
> > +
> > +             can2: can@d4034000 {
> > +                     compatible =3D "spacemit,k3-flexcan", "spacemit,k=
1-flexcan";
> > +                     reg =3D <0x0 0xd4034000 0x0 0x4000>;
> > +                     clocks =3D <&syscon_apbc CLK_APBC_CAN2_BUS>,
> > +                              <&syscon_apbc CLK_APBC_CAN2>;
> > +                     clock-names =3D "ipg", "per";
> > +                     resets =3D <&syscon_apbc RESET_APBC_CAN2>;
> > +                     interrupts =3D <165 IRQ_TYPE_LEVEL_HIGH>;
> > +                     fsl,clk-source =3D /bits/ 8 <0>;
> > +                     status =3D "disabled";
> > +             };
> > +
> > +             can3: can@d4038000 {
> > +                     compatible =3D "spacemit,k3-flexcan", "spacemit,k=
1-flexcan";
> > +                     reg =3D <0x0 0xd4038000 0x0 0x4000>;
> > +                     clocks =3D <&syscon_apbc CLK_APBC_CAN3_BUS>,
> > +                              <&syscon_apbc CLK_APBC_CAN3>;
> > +                     clock-names =3D "ipg", "per";
> > +                     resets =3D <&syscon_apbc RESET_APBC_CAN3>;
> > +                     interrupts =3D <167 IRQ_TYPE_LEVEL_HIGH>;
> > +                     fsl,clk-source =3D /bits/ 8 <0>;
> > +                     status =3D "disabled";
> > +             };
> > +
> > +             can4: can@d403c000 {
> > +                     compatible =3D "spacemit,k3-flexcan", "spacemit,k=
1-flexcan";
> > +                     reg =3D <0x0 0xd403c000 0x0 0x4000>;
> > +                     clocks =3D <&syscon_apbc CLK_APBC_CAN4_BUS>,
> > +                              <&syscon_apbc CLK_APBC_CAN4>;
> > +                     clock-names =3D "ipg", "per";
> > +                     resets =3D <&syscon_apbc RESET_APBC_CAN4>;
> > +                     interrupts =3D <169 IRQ_TYPE_LEVEL_HIGH>;
> > +                     fsl,clk-source =3D /bits/ 8 <0>;
> > +                     status =3D "disabled";
> > +             };
> > +
> >               spi0: spi@d4040000 {
> >                       compatible =3D "spacemit,k3-spi", "spacemit,k1-sp=
i";
> >                       reg =3D <0x0 0xd4040000 0x0 0x30>;
> >
> > --
> > 2.56.1
> >
> >
>
> --
> Yixun Lan (dlan)
