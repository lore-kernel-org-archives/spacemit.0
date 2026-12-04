Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796403098;
	b=a62qlI5F04l9MkSFpMHPbjwkDpXdVWoq+/9Kt8Vk+k5mr8lK0c0dB52yEqPxw36tJWfu
	 9CbGjR6VYo8h1KGlfrpMNhk84PRjSVLJC8C5DEqlsGe5/BVUc7JCFGuBQcx4TdEL6/isK
	 B3Nuli05Iwp72jp5ouMbjvgsEVTNO0cEV7S1veCmqYHj1Mtlmg9aI8P09Yq10UEVpF+uW
	 JRuBsePcXRbWR4UWfaZQZLJkRgRg/xWujprUIJBuSbH3lbrrq3UbB3m720EBTlp6y5IU4
	 gwOx0t67MsckdzCcGfiWnW/ixAFHxNpDOYZqRpo1Gw1KVhdV6zZ6KEwP5waDs+1xUog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796403098;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=OrcddwQWiXLOJVssfDe/f0TQZAtYRHpVQsg2Hz+ds74=;
	b=a4AfCgxSRMj1+QtGookTNB6GM2zOu95+OrQGKJaqrWfbcaH95COifrfODKI8O6shAVg8
	 pCdBgD+QZzxOlQDxqSxqlY/6gKOYADbW0Nu3FueOn1QmALjeYlotzTHWCqUbwdoxmzAIf
	 UVjeXuIv1esQNjP3x3F4TIen2Q/TZ2Rk3LXW9Zys6pDQjYbtTjwJEnNofyghY93xta7sq
	 bt9HFGk8GPRa1tjDg71+daMVmAgq+VWRpLxsCJjQy7t4zT6V1C/iBvZpUOLu8wRq0ySFI
	 LY4xKYBnnducjhkFjpKY66FLhqjkaqiwgmEOo3/iMO7qbEpb7hXt61UIh1pzVk5DIaQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zf4dPHUl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86BF5606A32D
	for <spacemit@lists.linux.dev>; Fri,  4 Dec 2026 16:51:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86BF5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zf4dPHUl
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b8a2518f7cso1278362a12.2
        for <spacemit@lists.linux.dev>; Fri, 04 Dec 2026 08:51:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796403096; cv=none;
        d=google.com; s=arc-20260327;
        b=pU9WiSDlpVKg7k66JfxOyNPrxM8RRs/+T+LdklDIVZv/m2rwFvS4XwJu4CQ5eMsRZm
         +oaBnHOFLFgxJh3PhTX/M8wXwuG9IzahIXsN/6+8wLa5BZlksnjCaF+ar6rQRAHjR1Ms
         B9qukUYVwvYEPxv4Ervx3ZMtEqCDvTSNUzmfDQ1r/TfzGEKzkm4Uge6FvEEIpfzHO7Sg
         Dfi4lHgxsCkd4QW9MJYI5M8gRUX9e3AwbvPjC90zphYjYaCysRittsqJLSPhkCSEoxts
         UyHnU3Qv4lExdHvuM/WS1+CFDAYr7IP242Fv/mHNuEwRwPmsJ1f2+uiPeIz+4xFG5dkK
         M9pw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:in-reply-to:references:mime-version
         :dkim-signature;
        bh=OrcddwQWiXLOJVssfDe/f0TQZAtYRHpVQsg2Hz+ds74=;
        fh=E4QKL0xYkBDoSbISiL2aDlBMuOqhJPd4DNhtgi/2K1c=;
        b=aupwc8vvhw4heJQVbyx8OsGU3f00HBDgg8Zj0xZWSW0pE7UDI+/+mxMuF7/CyTzqPQ
         EspKAGkOLe6a/U24l7H/yBVA9lEhxOCIptSxHmwa4PyCxqkRCMmK+awogZVxbHvi1eqv
         Z73N2XKgZnAl5W9INTzwSpKRKtLWliC3IdmZ06gGff/GyyeLVSPDYQD7ohmmtoJpfXAt
         ktoP7cRDKAr1xaAeTqKcXRK231bdCwiypFw5XP/sjDDVlq8YPNB1VNObckNqExeE34Yv
         kVNsRGFI/QIDuC/YpXLHQ0oymGtEryw2l+6ooX8egDKrtMz9kfzIMk8vINA9Lp+eIO3+
         FhAQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796403096; x=1797007896; darn=lists.linux.dev;
        h=content-type:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OrcddwQWiXLOJVssfDe/f0TQZAtYRHpVQsg2Hz+ds74=;
        b=zf4dPHUlqR4B4Hu3wTqOoS3eTLk0/jWi8YA3GjcBJDvCwohu4i4KM4rIumH1hVIYa1
         M7sYQV3kjjXohWnS96j80zgOl57pSBmMVK5a84n+4MWJRkfQP5NsfRzZAPrCFNti0L6B
         DNnnMnUIIcvEZw8qkZhRgB+SeUUVBq9Iv3CosMNzHOHsnzlEtC5XPnlEFlWxlPFK8Of/
         4SxiG9CZ2JJZZe1P80sNefNR+G+LuIwQ1Kjj2i0WcwmdxrP6fkdrh9f761QBwEPNbs4V
         CPhfovY5Vj4XVH24601fyqODxznTgHBRdaGXWMgaBdIsObR8mjnQemBhWbN3UZ4PPR9s
         S9vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796403096; x=1797007896;
        h=content-type:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OrcddwQWiXLOJVssfDe/f0TQZAtYRHpVQsg2Hz+ds74=;
        b=vB4ReeLwulG81SO2SkktOwIDJarO8MTzhGyFdpsy42UUA4BvyKkdqlTQeYsjdz4/k6
         oqAF9UwPsbNDjT/QnNi1JZQSqYh/aOq6tUlsoGEDm3WAdK1EkiEyjRL4qWPPy/R9XDNV
         ul+FxFmAwW43hdJ1FnO22aMjw4xNlFTfqYTBwtf+5weuwyLT1IeW8HcNhzZ7m8TR3u8l
         beHYT8dBqK3wKiVcxKkYoNe/ZDFZoy1SdakoEtA57gkJnf3R9uCH7HrBoPUuGWOMnqz0
         ppnWbkyktNVovXPbS8HqNSECIlmdvUJCX0FPwWvkvdOjYHTTLRGpMuXFrIHF5lSolapR
         PthA==
X-Forwarded-Encrypted: i=1; AL+hErG78YAZh2AekXzUkcxQ/UOtoedqhmC7tTegcHc+NUcGHHjVgSBXSoj/BhM0pUNKDxw4JOjiyf8vew==@lists.linux.dev
X-Gm-Message-State: APuU4Z9leiMEMbd+n1TrS5W1KPcHZt0P7MA4gp3xi09mmNsxgnF2EbAD
	wzufAMay0L99b8wLi8DiKSJID25MFlQbf6j1dJicRNVAzgskZ2yY9lxiquLD21WTWPEiTLpjx3P
	Boy3/fN2lrlC4PVK/vODskPsMn2wqO/c=
X-Gm-Gg: AZFdTZdGonMLggcRPrU+eycLQvknJZnf3P3vKkoW6Sg/0mJBUaH+DrN8zGg4VcaHBOf
	CnOpe7DHZUWL+LlgSNxy0+MgOSt2u++FXZqKSO3HEpanKZ7CzcUVQ7GpqRfGfVFgb0CVgS+lM9W
	RngbvLOKw5brphxt7GzCztZ7iQjbM9DibKp/CBcBXnlJCu3N27q41w1w832vKdUEiWF9CIfHHX7
	jMRGDp104dZD8dAbZUPgLD0JRSNzpHby376pbJ5hat8GL0GPV8AphvQ5vvDyMFC8jOVFLIY2aie
	qjbBYiiVzPZ9o7CWZewv9UI/5P1p6bt3GR13VcBW599r/zlbWWrpDWQ095EOyDb2eyS8w7BY1EU
	xIn9FJqSq4k4aNMntn4Yks0AX1VB9ZEmX/Ng=
X-Received: by 2002:a05:6402:4445:b0:6ba:85f6:9b4b with SMTP id
 4fb4d7f45d1cf-6bcc125d15fmr1850886a12.41.1796403095743; Fri, 04 Dec 2026
 08:51:35 -0800 (PST)
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261118104935.1716-1-linux.amoon@gmail.com> <20261118104935.1716-2-linux.amoon@gmail.com>
 <awS8c3RFkv1D07dc@aurel32.net>
In-Reply-To: <awS8c3RFkv1D07dc@aurel32.net>
From: Anand Moon <linux.amoon@gmail.com>
Date: Fri, 4 Dec 2026 22:21:19 +0530
X-Gm-Features: Aa3M54q8QL3GEx5LtmV91E_Y2ckxKIY5BCaYULjfx5j4VnsA84tG-f-ny5C8eKQ
Message-ID: <CANAwSgSbA4h72k33EsHk22eVez8=UG3RBEaP1KmQJvJoAPLTQQ@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] riscv: sbi: Register SRST handlers with firmware priority
To: Anand Moon <linux.amoon@gmail.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
	Andi Shyti <andi.shyti@kernel.org>, Sebastian Reichel <sre@kernel.org>, Yixun Lan <dlan@kernel.org>, 
	=?UTF-8?B?UmFkaW0gS3LEjW3DocWZ?= <rkrcmar@ventanamicro.com>, 
	"open list:RISC-V ARCHITECTURE" <linux-riscv@lists.infradead.org>, open list <linux-kernel@vger.kernel.org>, 
	"open list:I2C SUBSYSTEM HOST DRIVERS" <linux-i2c@vger.kernel.org>, 
	"open list:SYSTEM RESET/SHUTDOWN DRIVERS" <linux-pm@vger.kernel.org>, 
	"open list:RISC-V SPACEMIT SoC Support" <spacemit@lists.linux.dev>
Content-Type: text/plain; charset="UTF-8"

Hi All,

Gentle ping. Any more review comments on this patch?

On Tue, 24 Nov 2026 at 03:51, Aurelien Jarno <aurelien@aurel32.net> wrote:
>
> On 2026-11-18 16:19, Anand Moon wrote:
> > The SBI System Reset (SRST) extension currently registers its poweroff
> > handler using register_platform_power_off(), which assigns it a lower
> > priority than the default PMIC poweroff handlers.
> >
> > On platforms where OpenSBI handles system poweroff, a PMIC handler may
> > run first and perform I2C-backed regmap operations in atomic context,
> > triggering invalid wait context and scheduling-while-atomic warnings.
> >
> > Register both SBI SRST restart and poweroff handlers using
> > register_sys_off_handler() with SYS_OFF_PRIO_FIRMWARE. This gives firmware
> > handlers precedence over default-priority PMIC handlers and avoids
> > board-specific workarounds in individual PMIC drivers.
> >
> > Defer handler registration to a device initcall because sbi_init() runs
> > during early architecture initialization, before dynamic memory
> > allocation required by register_sys_off_handler() is available.
> >
> > Preserve warm and cold reboot selection, retain the existing legacy
> > poweroff fallback, and report handler registration failures.
> >
> > Cc: Troy Mitchell <troy.mitchell@linux.spacemit.com>
> > Cc: Aurelien Jarno <aurelien@aurel32.net>
> > Suggested-by: Aurelien Jarno <aurelien@aurel32.net>
> > Signed-off-by: Anand Moon <linux.amoon@gmail.com>
> > ---
> > New patch:
> >    Link: https://lore.kernel.org/all/20261110061429.2036-2-linux.amoon@gmail.com/
> > ---
> >  arch/riscv/kernel/sbi.c | 43 +++++++++++++++++++++++++++++++----------
> >  1 file changed, 33 insertions(+), 10 deletions(-)
> >
> > diff --git a/arch/riscv/kernel/sbi.c b/arch/riscv/kernel/sbi.c
> > index af1ccea222f1..ab6e5bf25411 100644
> > --- a/arch/riscv/kernel/sbi.c
> > +++ b/arch/riscv/kernel/sbi.c
> > @@ -512,23 +512,50 @@ static void sbi_srst_reset(unsigned long type, unsigned long reason)
> >               __func__, type, reason);
> >  }
> >
> > -static int sbi_srst_reboot(struct notifier_block *this,
> > -                        unsigned long mode, void *cmd)
> > +static int sbi_srst_reboot(struct sys_off_data *data)
> >  {
> > -     sbi_srst_reset((mode == REBOOT_WARM || mode == REBOOT_SOFT) ?
> > +     sbi_srst_reset((reboot_mode == REBOOT_WARM ||
> > +                     reboot_mode == REBOOT_SOFT) ?
> >                      SBI_SRST_RESET_TYPE_WARM_REBOOT :
> >                      SBI_SRST_RESET_TYPE_COLD_REBOOT,
> >                      SBI_SRST_RESET_REASON_NONE);
> > +
> >       return NOTIFY_DONE;
> >  }
> >
> > -static struct notifier_block sbi_srst_reboot_nb;
> > -
> > -static void sbi_srst_power_off(void)
> > +static int sbi_srst_power_off(struct sys_off_data *data)
> >  {
> >       sbi_srst_reset(SBI_SRST_RESET_TYPE_SHUTDOWN,
> >                      SBI_SRST_RESET_REASON_NONE);
> > +
> > +     return NOTIFY_DONE;
> > +}
> > +
> > +static int __init sbi_srst_sys_off_init(void)
> > +{
> > +     struct sys_off_handler *handler;
> > +
> > +     if (sbi_spec_version < sbi_mk_version(0, 3) ||
> > +         !sbi_probe_extension(SBI_EXT_SRST))
> > +             return 0;
> > +
> > +     handler = register_sys_off_handler(SYS_OFF_MODE_RESTART,
> > +                                        SYS_OFF_PRIO_FIRMWARE,
> > +                                        sbi_srst_reboot, NULL);
> > +     if (IS_ERR(handler))
> > +             pr_warn("Failed to register SBI SRST restart handler: %ld\n",
> > +                     PTR_ERR(handler));
> > +
> > +     handler = register_sys_off_handler(SYS_OFF_MODE_POWER_OFF,
> > +                                        SYS_OFF_PRIO_FIRMWARE,
> > +                                        sbi_srst_power_off, NULL);
> > +     if (IS_ERR(handler))
> > +             pr_warn("Failed to register SBI SRST poweroff handler: %ld\n",
> > +                     PTR_ERR(handler));
> > +
> > +     return 0;
> >  }
> > +device_initcall(sbi_srst_sys_off_init);
> >
> >  /**
> >   * sbi_probe_extension() - Check if an SBI extension ID is supported or not.
> > @@ -677,11 +704,7 @@ void __init sbi_init(void)
> >               if (sbi_spec_version >= sbi_mk_version(0, 3) &&
> >                   sbi_probe_extension(SBI_EXT_SRST)) {
> >                       pr_info("SBI SRST extension detected\n");
> > -                     register_platform_power_off(sbi_srst_power_off);
> >                       srst_power_off = true;
> > -                     sbi_srst_reboot_nb.notifier_call = sbi_srst_reboot;
> > -                     sbi_srst_reboot_nb.priority = 192;
> > -                     register_restart_handler(&sbi_srst_reboot_nb);
> >               }
> >               if (sbi_spec_version >= sbi_mk_version(2, 0) &&
> >                   sbi_probe_extension(SBI_EXT_DBCN) > 0) {
>
> Reviewed-by: Aurelien Jarno <aurelien@aurel32.net>
> Tested-by: Aurelien Jarno <aurelien@aurel32.net>
Thanks for your testing.
>
> --
> Aurelien Jarno                          GPG: 4096R/1DDD8C9B
> aurelien@aurel32.net                     http://aurel32.net
Thanks
-Anand
