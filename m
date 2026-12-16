Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440634;
	b=mz19pF03A1mb5otZezlr8iOPj2OZwqKYa68zXM1GceUtHQZd2E/i6uVmIoBId5UGJ2cH
	 XmZ3d01bjJmX5dChWRQ8iPzL8rdQWJVDpsSyRAOJWm27oLK27lTLLa/ctnL4OgZuv2Q0A
	 BswPH/DkyI5dHJww6ZlojLjNO0jNZti6oRvTuyinxu2WEHMUKYI184PmuPl4bJUc/WiJa
	 6jOfuICR07hfVH9H5iH2MvWPD5bckPPGJhS/ZPpxcZ27heKlnC90A3pkG3efXIynJqam4
	 S2+ibSeKcqC8lArd14KvbAxBGah+xIZvt+VUMN5tw5gPxDTIEsp0Lp8F5tzeTnJWkGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440634;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=F28X4V2ePvsaA5774yL8tH+TH1TaoihTCsxRh2THqCQ=;
	b=U8ukTKaCbHJ2swD1L0i5lSrPOwxK9btelCbzT17pNPeVBeDMZl85Hqs4CnZpjNaXC+kX
	 yiAZu3hrfPeIgw94TFrCFct3IuWBe5/LgX0J1w9JgGkdjL3eiYzsdfNt4bc5ut0kXXHxG
	 85of8SPVHhrfuNwF4HRIke/wdVYD/PSg4dOkbgSXwgYDQmaWUlsZ/qivvnTRO3R01KK4Q
	 9uNQnq70VGV+cf0pmzyYDHtsQ9msNpxJxMtFanszZPsXotVmiOV6Fe0LV/x03tjR5Bdr/
	 FVd1JoAijkB2PWBcIrY0WUsQmDMSTNJy6nE3C4sXCZANYwjthXmXEDWmofy77x9Mg3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HimA4XQf;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32E1F606A324
	for <spacemit@lists.linux.dev>; Wed, 16 Dec 2026 17:03:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32E1F606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HimA4XQf
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f49f3fe7fbso12724175ad.2
        for <spacemit@lists.linux.dev>; Wed, 16 Dec 2026 09:03:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797440633; x=1798045433; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=F28X4V2ePvsaA5774yL8tH+TH1TaoihTCsxRh2THqCQ=;
        b=HimA4XQf9GvxQYs1fgsjERjfhCz3ewbIScr43NlZJp3zru1j+ztDs1Pv+knWYCwiE9
         V01LbjYUcGsq94pu4JncAFb232hw5etF8fxqh1vhCwxi2MFL0gsJu4MAq6WMi6Ki621R
         bKouhEq5Svm+VHjqgaTr7UNAjput2gKkKbxV0L+w/afwggzWfNX1tVpmVyjds6Df823E
         dU+1Qtgx77+NPX5b9Jnh2sX55iCsBcn+1/rs0UmXFuMCPbZsZY+A/qwZemhM8pwBqILf
         uE2BWlpkQX9LpsH5vOVW4PWEasTjZtJfmQNtGvJP5cyzTXv91I4N0+za3gTpQpr+OkZx
         6QKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797440633; x=1798045433;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F28X4V2ePvsaA5774yL8tH+TH1TaoihTCsxRh2THqCQ=;
        b=QBOGt1iUyoszc+wxfzyHussQ2QarSGgkMx3ttwhkW7uO1pFLNhj6C3bsCiF5lwNtcL
         FajSM/p809KmOgStMUURDYDmL4bO4vfGClw98XPfZCmyjg1Ge54bdF9k6es0iz1igyNr
         fa0YnZky23onc75kBDOu5usF6qTEaQ2ZW3UQYtd6DJLvYT9FWbikyDM6thYHusiHK2sq
         PuS6MprKziyAHxdIymCWT96Ke0hJ8smj6sMaoA1sG7ezkz1pew4NUHR0q+E4dYu2e3BV
         3YqxSR1ZPFLi2mSl4FYanWJP/fzcg/gbI45Q+0A9e+CpxRzWj8wMXGkwO7eHdHETmX/H
         ciQg==
X-Forwarded-Encrypted: i=1; AL+hErEmpx1sabYAXzTPQZzhZuXqsplw5AnwkS8lUe0WvpF+F1hC6guuTNjhyXr4QOV0RLK1/6btwU6tpA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEX+m5uIUi8DZ0x7TxbL6VTZ2WZCWWzHRUzr+4HqFQwrVzpCfqy
	KYJmpIer3pS0Bxgs07jRYiagrfwJVyNuSIV7amgiszTJEH1WBelDgxM3
X-Gm-Gg: AZFdTZf3amgYcF88gTziMtPjUa7hjH8PHzx4GNiP+/6N3GlH4STz35fewNWoYdL60Ha
	4tMx/4kW1kErk8VCCFuxSZ4jWR9koYi469uGx9p2XXz+Vns8Hzn+az6vdi/8D70Ta9gPcuCQwr/
	h2G4DJXpUAQkjp5IVGXpIgQbrmP7TIcQy6Qry9b/rsJEpO08Q9GDSS6MY9hjOb61O1IMGN7CcKX
	cPLe3+CDXS7UXqIlGXR5x8ZqoAE82uvSvodZ7gvHvFrt5fQ81Lp6xmrIY0pKuf0TnfAMjsmjBX9
	vvyi8Or4gFdjKUnYEIfOLhCz7VqpixGIhWf1jJUOKVMglJI8Nlb2nJuOSCtbTuDw1QL7hD6tp5w
	Q1GsjlprDaRggAmQS035e9+YPUAxobgYxeE5SxlEbm4IVrrE5BYLC8BD0hw/cC9QdeZhp2uuR3S
	QyPCEybDWh7GY5gInV+rF2IwqoJ8TFqpbEp2Mbzl/LZ2suOnVB564+ra0y2vhTAa2LD/WcmOTfx
	tf/QMSdCTNgAAs81WINCLPgdpA3gttkVuhxWa6lIcxQi5rW+h4yPSwyp2J3PBgxeU44WXSBI9zi
	OKl7XB2vJ1yXnitiiT9Z10/3clIiMaa6B253wEab5mKk4X4=
X-Received: by 2002:a17:903:3203:b0:2f0:2ff0:12c6 with SMTP id d9443c01a7336-2f51f635f32mr27885945ad.33.1797440633456;
        Wed, 16 Dec 2026 09:03:53 -0800 (PST)
Received: from duge-G3-3500 ([138.199.21.229])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cf9fafsm51033545ad.70.2026.12.16.09.03.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:03:52 -0800 (PST)
Date: Thu, 17 Dec 2026 01:03:41 +0800
From: Jiayu Du <duge1256@gmail.com>
To: Iker Pedrosa <ipedrosa@redhat.com>
Cc: daniel.lezcano@kernel.org, rafael@kernel.org, rui.zhang@intel.com, 
	lukasz.luba@arm.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	dlan@kernel.org, troy.mitchell@linux.spacemit.com, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, p.zabel@pengutronix.de, 
	me@ziyao.cc, linux.amoon@gmail.com, shuwei.wu@mailbox.org, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, linux-kernel@vger.kernel.org, aurelien@aurel32.net, 
	srini@kernel.org
Subject: Re: [RFC PATCH 2/3] thermal/drivers/spacemit/k3: Add temperature
 sensor support
Message-ID: <efkrvkxggvernkvvmhn4ussj6iju55kgygxvnsp6ss24m77pah@4zwyxhhcsk75>
References: <20261204142313.137015-1-duge1256@gmail.com>
 <20261204142313.137015-3-duge1256@gmail.com>
 <197f7871-8021-41dd-92c2-24840455e52c@redhat.com>
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <197f7871-8021-41dd-92c2-24840455e52c@redhat.com>

Hi Iker,

On Sun, Dec 13, 2026 at 06:55:45PM +0100, Iker Pedrosa wrote:
> On 4/12/26 15:23, Jiayu Du wrote:
> > +static void k3_tsensor_init(struct k3_tsensor *ts, u8 trim)
> > +{
> > +	u32 val;
> > +
> > +	writel(K3_TSENSOR_INT_MASK_ALL, ts->base + K3_TSENSOR_INT_EN_REG);
> > +	writel(K3_TSENSOR_INT_MASK_ALL, ts->base + K3_TSENSOR_INT_CLR_REG);
> 
> Writing all-ones to K3_TSENSOR_INT_EN_REG looks a bit ambiguous at first
> glance, as it reads like enabling all 32 interrupt sources rather than
> masking them.
> 
> Could you clarify the intended behaviour of this register, or perhaps
> add a brief comment explaining its polarity? If the hardware behaviour
> is not fully confirmed yet, it might also be worth checking alongside
> CFG bits 25/26 with SpacemiT.

The intent is to mask all TSEN interrupts while polling. The
downstream driver also writes 0xffffffff to INT_ENB [1].

I've asked SpacemiT about the polarity and am waiting for a reply.

Troy, could you or someone else at SpacemiT confirm on this thread
whether writing a 1 masks the corresponding interrupt?

[1] https://github.com/spacemit-com/linux-6.18/blob/7d17e358c660f1046eb1f27f26eea33955813afd/drivers/thermal/k3-thermal.c#L46-L48

Thanks,
Jiayu Du

> 
> -- 
> Best regards,
> Iker Pedrosa
