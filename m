Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA931606A33C
	for <alsa-devel@archiver.kernel.org>; Wed, 16 Dec 2026 17:03:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=LMR9a+oC;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DpBfEWR5
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id F030860224;
	Wed, 16 Dec 2026 18:03:43 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz F030860224
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797440634;
	bh=kFUyQUCR5FMkTgI6OV57rP4D7PdF4G3u6M8RmOBL8Zg=;
	h=From:Date:Subject:To:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=LMR9a+oCV6SJGrGJDbfKz57rrunviJCIgpmBF9t1MMLr6qk8oLnWooQyAHab6s+Ud
	 BdFTjVZB8TcAz025C6EI9MaR6kk4X5/0kQO+0yTARUcuuIOP8h0SvHpOnlNza5vGMS
	 H2XzcuqFX1DGgEudrJDNr30LDP+9Z5ZKyJQ885c4=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 18267F80C72; Wed, 16 Dec 2026 18:02:00 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 1EA31F80C73;
	Wed, 16 Dec 2026 18:01:58 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 980B7F80549; Sun, 13 Dec 2026 10:38:18 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=alsa-project.org; s=arc; a=rsa-sha256; cv=pass; t=1797154697;
	b=O2ciqtufchuxFEsDF+kDaogV15mvrvKnlWdxx/zC+MPZRv68OYqCNqMiFIqpEssdn8Aq
	 hcEJ69HSLTQ98wsm0JeNRHKt0PpZYsd3Zp0mf3x0rrPN2BzzJIAwF14HvG379nwufN8KV
	 Z9m0mFPGg/u7+lWIofRPVDinnW0RbkQEnAai2elGApI7lW3RNQdeu1hikCz7fT1qH8Uoo
	 EgS+y51DTKYZGvCAE2llPyiXHGtm9fYU/0MrGTgY/Py+YVDNgyA1z9tDQr049OHlasW7D
	 9KxKUdh3yfqHbnC0eSAXaCIT6Lwhm70zOY0UYq1F25w4IJaBNzATq5BljlSIlSh36Kg==
ARC-Message-Signature: i=2; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797154697;
	h=DKIM-Signature:From:MIME-Version:Date:Message-ID:Subject:To;
	bh=kFUyQUCR5FMkTgI6OV57rP4D7PdF4G3u6M8RmOBL8Zg=;
	b=L/JXQZQK+g5S8MsPs3OKJxWKn3+Q6JozhnSlZ/BLHEOoUEaopRqWknfphSePW5mNevnm
	 H1wHHRl5FoYWRSWcdD/haxYqy60fLDC45BBCUpEqnceVzKHzMxxqon8yB9I/Di5A4AbIo
	 xfO3zseh6yCyjQYdkUCjNCB9YPf/2ba6iNk5Fi0yDjWaOnpl8cNGurn8YJiCQBA4yNlwT
	 HHroW8t0VcP3YLAMArvKKASEvqSs181pDrHQtOwomGnLwptEfJ4JpJ4Dr7/yce0y3SNPE
	 OVBV/eMxZGxVKo/FW59y/hY5jDuHhe89lSQ4AlAcW4bQFwZyuBbUX0m0jlSUstqGAOA==
ARC-Authentication-Results: i=2; alsa1.perex.cz;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=DpBfEWR5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com
 [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id CDEAFF800D2
	for <alsa-devel@alsa-project.org>; Sun, 13 Dec 2026 10:38:16 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz CDEAFF800D2
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=DpBfEWR5
Received: by mail-ed1-f42.google.com with SMTP id
 4fb4d7f45d1cf-6b8a2518f7cso2476025a12.2
        for <alsa-devel@alsa-project.org>;
 Sun, 13 Dec 2026 01:38:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797154696; cv=none;
        d=google.com; s=arc-20260327;
        b=IgsLyeCnXHKmq0dlXJqSFL4FwOKRasmmAwhih906aMtGt9+8Ten4ykcgkZKtB+4zjC
         CL2qSZON/VkDu6VRukWo+lx4iu67gBGSK9FF6WziDr22HImzAj2kMQtcxMbc/buoO9p2
         uBelqrALeZ52D3Bn3lYznCBJtBgg1w5HkcIbRAoF4y2axwh8wq8QgCcgikjkzCia0qfC
         Q6HwnLG7Srov4e+7kGFBrFQsEyLpr/f5//DK+9ahHwHK9/RX7xesnjZJ1eaVUPhwdSYo
         t8BlpXoB22gsiZ5QV2PmymJTQRhbjnSZEvq3cXgvshwZhRc/L4fPsrGvzaEnixV08Xh2
         yGSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327;
        h=to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=hLZd1bkkFCllQyslcHGv9YnE/UVKeB/GTKoIUQ50EXU=;
        fh=s1h8N4U4ASgl2diPi2yKjEmsLSTuwbZjYBDYrAXLUvw=;
        b=Lxs1P/biNqHXl6h5m4sqgSVsNf0x/pt5KqK7ic4t9k6Q5tlA5Udt0XC+qU9+Zj1BUS
         It8Lpy0iVcJsH1k4ZWf4Jri7WjIGUqOpYxhrHu2TpS6X2IZtdeY/7Mpc6rCoNxcKGTVt
         s1Qq+gASUG8dsceCKuhZfe+s3HBlzyz0qs0WpADyo58bNw43iCp0YdopwgJhVQ9TZxEI
         Kg3/tL7A4ybwWAFLZKZ7jq367u5fA/SPMCmLs5AK5eYiaZ8EJuzZ6+1vqxqpTBXmRbY5
         EzMtCqIQLUIEyQWO4uAk3OyxVgELqNdyHhJdQudLK46vpW5eQ+IPBciOjHgkTu1i+QQz
         +mOg==;
        darn=alsa-project.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797154696; x=1797759496;
 darn=alsa-project.org;
        h=content-type:to:subject:message-id:date:mime-version:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=hLZd1bkkFCllQyslcHGv9YnE/UVKeB/GTKoIUQ50EXU=;
        b=DpBfEWR58+rT5+Pg3FghzsrXcLnhx3/v/ruJhkdUxE12NcSTIL0G4G0I8MmX6Iyzgd
         dgUfUjOpXn16rBREcwpbpIenxzkYvAPuDH9ZrMyRUIHS5UJh2OnaV232D02lxoM8ECpd
         o04iTDwmNpuEcXAzfPFx5Z3YkqiubcbwbwTpVRHIOqdetOehqnrxnoczHB0W2PhL8wOO
         g3z52DV2mJa992SKYjsbqlOBGQ0oj0Ar9IcWwHidwF2m+Nab3j48MzHFsR7mnRXtaWdw
         b3BmtOVHXOMFv7fs1qVlA3rzSyx1w2Nl8Umi/1cYDn6rrxDOl+ugnp7GwWp1hoLYDshv
         tBPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797154696; x=1797759496;
        h=content-type:to:subject:message-id:date:mime-version:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hLZd1bkkFCllQyslcHGv9YnE/UVKeB/GTKoIUQ50EXU=;
        b=mZD3UOw3A0J/gjGvekZdkduwLkdD6VvD+IDl8djrsPFiD/VL6SR7PUeuceA6v/JT78
         Vyuv75HBAUPLrogGpVlfTh1De8LKI7jayMpsN75SO7rhN3WBnXS2BwlY7+bRV4hHGCAM
         AKPbtPZsdR7f8o84ZV35s/LxljVuwVCdezf6+8IvlR3ojaKWmc0LbdmlYGU8p52vZbuQ
         pKHkreS6bN5yrTOMo9LTE9ww0mAyH8+vE3hNF0ink1bT9trRe3ZDd5OIYnpW/bQePO6B
         zH2xyL6pwtgeIpBx1TVjHOfnvfWRH/uBonVBoh9WR0cLHwYmvxuqEkkfJt1DKwtDo5hm
         rSLg==
X-Gm-Message-State: AB4q+uGGXXaAI/+Rysv4zWzP3nG133EmghBaTsIh1ZXc8EZOeV2+KS+t
	P0/UPQWVKfQFoA/bsHN8hhQ1tlwvMs3bA4oNEKl/Vu2ZdU28byW5hUSlYAxuVi5YXAaJQmGh7W1
	4P+xGEFvx09YNN3qx+mvaMXZbxXQWu8yMSw==
X-Gm-Gg: AZFdTZeskCPIq/lCroxDgheMaW6YJBlhiBYDo1T5FfSa6SfURC8PdceYE9WVuZ0zZxD
	YnJFEwpejhjMZRamnKg2DaqQeFBaJOm3iB+B/RgucHZD4h69Ii6hpQnLo1LeY0i5UNc7ooyf++Z
	mwNVsCeJRmolO6pELTjWLytPykEOYJTpOvDERHQyeqRBNVOeBZMz1HNBdoaRu82aQvFVUpnaHmC
	elqSWH4+1T1YgUS33ubgJbqkLmHitz/039dgkTXuY6uSnNO/civ2So3vcrEeRHYGIzw9mZ2ShIc
	TkIImz3Gtu688qo2Eai/IuHcBpE3EVo4m+ZYhj1xSBjDEReIvY5br5+5EtNASBYTuVcpnIU7p3e
	pcfnOpEhumFYSlCZRiXWCLxvEjRDplg7T+t/5KcmOt4hGCNsDUQ5VEeLb4JQaAOV3JqU0pb3RBt
	SZZrAc1l8GynPoVlKMKuuG4UpkqhORpl7x
X-Received: by 2002:a05:6402:c6cc:10b0:6b8:f674:e099 with SMTP id
 4fb4d7f45d1cf-6c3c703e6fdmr845858a12.34.1797154695664; Sun, 13 Dec 2026
 01:38:15 -0800 (PST)
Received: from 138594053405 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 13 Dec 2026 04:38:15 -0500
From: mscardovi95@gmail.com
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 04:38:15 -0500
X-Gm-Features: Aa3M54qkKV7wFltCOEcQI6C7yrbHLl9yd49waC-OhWBA17owfEXiuH-rl57jW14
Message-ID: 
 <CA+BmzhHabT-s1OO=5rew8c0oyw6LOa=MmsNpiKaUGXZy4eqBFg@mail.gmail.com>
Subject: ASoC: Intel: soc-acpi-intel-lnl-match: Lenovo Yoga Slim 7 14ILL11
 (83R0) matches RT711 machine instead of CS42L43 - no speakers
To: alsa-devel@alsa-project.org
Content-Type: text/plain; charset="UTF-8"
X-MailFrom: mscardovi95@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: ZT5AAMC7BXXW264KHW6FDDE2MRUVJEHN
X-Message-ID-Hash: ZT5AAMC7BXXW264KHW6FDDE2MRUVJEHN
X-Mailman-Approved-At: Wed, 16 Dec 2026 17:01:11 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/ZT5AAMC7BXXW264KHW6FDDE2MRUVJEHN/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Hi,

on a Lenovo Yoga Slim 7 14ILL11 (machine type 83R0, board LNVNB161216,
Lunar Lake, Core Ultra 7 266V) internal speakers do not work on Linux.
The machine officially ships with a Cirrus Logic CS42L43 codec
(Lenovo PSREF: "Audio Chip: SoundWire, Cirrus Logic CS42L43 codec",
4 speakers with Smart Amplifier), plus two CS35L56 amplifiers on SPI
(sidecar/bridge configuration, audio fed from the CS42L43).

However the DSDT also enumerates an RT711 on SoundWire link 0, which is
not physically present (the same mainboard ships in an RT722/RT711
variant). The Lunar Lake ACPI match table appears to select the RT711
machine, so the wrong topology is loaded and no Speaker PCM is created.

System:
- Fedora Linux 45 (KDE Plasma), kernel 7.3.8-300.fc45.x86_64
- alsa-sof-firmware 2026.09.2-1.fc45
- alsa-ucm 1.2.16.1-2.fc45
- DMI product_name: 83R0
- DMI board_name: LNVNB161216
- DMI product_sku: LENOVO_MT_83R0_BU_idea_FM_Yoga Slim 7 14ILL11

SoundWire devices enumerated:
  sdw:0:0:01fa:4243:01   (CS42L43, present)
  sdw:0:0:025d:0711:01   (RT711, phantom - not present)
  sdw-master-0-0
Amplifiers: cs35l56 spi-cs35l56-left / spi-cs35l56-right (Rev B0)
DMICs in NHLT: 4

Default boot: SOF loads sof-lnl-rt711-4ch.tplg. aplay -l shows only
Jack Out / HDMI / Deepbuffer Jack Out, no Speaker device, and the jack
links fail repeatedly:
  soundwire sdw-master-0-0: Program transport params failed: -61
  SDW0-Playback-SimpleJack: ASoC error (-61): at snd_soc_link_prepare()

Forcing the Cirrus topology and the sidecar quirk
(options snd_sof_pci tplg_filename=sof-lnl-cs42l43-l0-4ch.tplg and
options snd_soc_sof_sdw quirk=0x10000, SOC_SDW_SIDECAR_AMPS) fails,
because the machine driver never creates the SmartAmp DAI link:
  sof_sdw sof_sdw: Overriding quirk 0x10000 => 0x10000
  loading topology: intel/sof-ipc4-tplg/sof-lnl-cs42l43-l0-4ch.tplg
  Topology: ABI 3:29:1 Kernel ABI 3:23:1
  error: can't connect DAI alh-copier.Playback-SmartAmp.0 stream
Playback-SmartAmp
  failed to add widget type 28 name : alh-copier.Playback-SmartAmp.0
  sof_sdw sof_sdw: ASoC: failed to load widget alh-copier.Playback-SmartAmp.0
  sof_sdw sof_sdw: ASoC: topology: could not load header: -22
  error: failed to load DSP topology -22
  sof_sdw sof_sdw: probe with driver sof_sdw failed with error -22

Blacklisting snd_soc_rt711_sdca does not help either: the card then
never registers (deferred probe waiting for the phantom codec).

It looks like soc-acpi-intel-lnl-match needs an entry for this layout
(CS42L43 on link 0 + CS35L56 sidecar amps), or a DMI quirk for 83R0,
so the CS42L43 machine is selected despite the phantom RT711 in the
DSDT. Happy to test patches and provide alsa-info / full dmesg / DSDT
dump if useful.

Thanks,
Marco Scardovi
