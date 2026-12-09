Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20A28606A32F
	for <alsa-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:58:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=kWdBbVDy;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kD2GFi1R
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 9072760233;
	Wed,  9 Dec 2026 17:58:11 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 9072760233
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796835501;
	bh=FpoB6Klpv3Gef/mcT203oMwOBCfmkKOtX8DBtT5q/NA=;
	h=Date:From:To:Cc:Subject:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=kWdBbVDyfWMcaXJVUfbZ/gB6v0RvSR/jCX8FmcPgzFvlm+VYzL5rNeYC6VsTmKdcT
	 ZtCB4sUSBMbmIRlPwcDnBVUJysbNUfWxz17txVS4oq1aiCXTEG0kWvT4Y3GB0Rd5Ff
	 zFyyb8upCR4lqAO/k9NgHfigaobqQPCPkwc/h08A=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 1D71BF806F1; Wed,  9 Dec 2026 17:56:16 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 8117BF8070E;
	Wed,  9 Dec 2026 17:56:15 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id DAAFDF80301; Wed,  9 Dec 2026 14:51:53 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Status: No, score=0.2 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,FSL_HELO_FAKE,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796824313;
	b=hHJ40JwE0YHyeWcXMSTYt2xX49iGPU/skoscqYkVLg7L1Y2ydjc82kf3GworwrzC0PlA
	 R9P6poZvfDEwcL+jExz1gMqbCRKn2yv4sir6Wc7TXo/kv44vGc2gGjlPQISUw1yE0618a
	 +a1AJ/W/mVpM8AflPAJQ77UzHD2eUJWrcY0MUrMzolGQT8XtHEq+UMcJeBloVTZvpijyR
	 N++R0MiLR6/2uITETosxmbQcFZ5o5SCl++7ckoKe2kstIjGnZZernjFgC9B0/6Wh96B93
	 yeD4sF+2oiY3PBVEzx3nRx/H0MHiiakQCOQ4dwG3BDhH5MLhBw5EssYzB87D/OdtF9A==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796824313;
	h=DKIM-Signature:Date:From:To:Subject:Message-ID:MIME-Version;
	bh=FpoB6Klpv3Gef/mcT203oMwOBCfmkKOtX8DBtT5q/NA=;
	b=XbTwijmfWPLwu6UN/gtWxdtRgnyS2JwAY9Yg8U51lDOLDiJqK8fN6+hcpA9j1POLAD2U
	 K1QGaJ7VcNsns3c2e6VTFYrmc5ATABouFgdB3SLqbrDqEHySCz8qL5myKJflXLsKwmngr
	 fapgRafBjypJUCntSi1yIKEaynyonHg4BdpmpEY66drY463J8RkvtmanfU+D81qN2TAsA
	 jFwYmupejb8QV5fuK+mVHBIFrt77hU8A0IwweGi5kZJKB15reA2KzUfbDMKGTI17cf8OU
	 ebiANuc2+X+1si8aB8ARcgUhEP7wRFysNTYac+g61GRTx+wAID6U4KKlY9FxVH4RySw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=kD2GFi1R;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com
 [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id E10CEF80301
	for <alsa-devel@alsa-project.org>; Wed,  9 Dec 2026 14:51:51 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz E10CEF80301
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=kD2GFi1R
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4bba60271d7so7426705e9.2
        for <alsa-devel@alsa-project.org>;
 Wed, 09 Dec 2026 05:51:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796824311; x=1797429111;
 darn=alsa-project.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k775GrJudmsLqiPg+byXzNRRJJUtXkfKgaqF+xP7H1E=;
        b=kD2GFi1RLDMxQVXT+MNEmxCIUkIp5hdSNwxJ5G0RCj4YK+9L9VLdR3mY0vsWNdE27C
         4/QNDN3aUkf/Y8/ymi7b6NbArsHxNV49lSHXf4K9d9qeCtCocNDCL4zD1SF0IlDor7KT
         EsJvEZDRwh2XPjibR//ubrJnFNyNnIBNlgeQPZv/HDvQY8/FdVHC8MwN5RBtEWAm3+nC
         4g2ZEkC7QfBXViBBXOzrDWaBOIdy33bXwCZ+pAPcRssYo2E7UkiA4f8DdPiEFuGaDpBy
         lFGIlhkQAv+0WzuEabr1O5ZAzn1gLsJhH6Ru628ouAjcETasfHRfGDunBU+d+hd9hWbu
         /jlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796824311; x=1797429111;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k775GrJudmsLqiPg+byXzNRRJJUtXkfKgaqF+xP7H1E=;
        b=QzwXjOh0020g2dlQE67ICqfD9zm4Cdu8Ywtf5Kpkbf4C/G7nqIrNC1LjrvBOrXU5bC
         hdNZ9PEnJf8LpJrHKGkN/JJLr0BMEl1SOCuiKxQ1e5gwsrQvApWl0vFOqqn2W1KS/iwX
         YmGWWX5spj3sJcia4cyY4lx3OgLDmeBkVZnpojEokJZiLAezs8yO/W5NvF2DHyiRW91z
         CI5bEJCPkwpzdipFwi3VcX66VD97tNkbjCkvkC8MFiOcx/WkHr0ZOuKp0eBS41Ui8Y3Y
         Pu7fhkTR6p0Z6YIB87c/rMhcWf031aVEBD7kdPcsYxalEn4lKDGo1TcDdi+9ARGdUuo7
         FzDA==
X-Gm-Message-State: APuU4Z/h9719L4u9mVzVkjjRDc+C2Ylgn6xFwceJon06vHtlWpJARy/Y
	4ji+S4xa1xD9KtTfmg60zl7g3fiRU1vpTZKTz+EPJxnZFfLyhDyM6JcToTXG+bCd
X-Gm-Gg: AZFdTZdLItv0AOAJBU5e1r+uqtwHtJfQz5d/DMnwnhVg5Cj7ZKnUrdwHYlbzfuE3o3b
	/f4HO7Adar7Lb6Rp/7VPEBoWPKPoxfYhUZmzaf0/uvjfonNg2+ferueijvIX8JlElRXzYID60eB
	Wh+hkb7wc8SoUrSFG/16aLRt9AUXUyAYF52OI64umqpIz61BjIsupYnkEZ9dBtFNYbwvUjEdluE
	6kxW+M36u9AiEVhAZ6VA38TJeWT5bBMneO21KIubJsEPEh+1bgHeLBwmDU26/SBDZpJGqRAa0+w
	i+YOwNGSIyPI2d1S/idZxhYMIxIrXsV1+fxlbjuv8p1+orJUNTJ2n1tPVlgp+gGQfi8SpyogwTp
	CnCEQscMKeB3Ji+egcx/oTu8NaPZyDQ38PfC99QNjkuTeEA9udMr0lj9L4WsfFiGcPfLKYo1Ys6
	veKVqAS7CGhlOYKTm9aekNdwRA31vWWRw/v/ccI2Bj+qt04Tv5U+8prNF2p4peL7t8ubo6s12mo
	YKxJDaJ0DstI1MYRaUjDgVASeZvIMpVorW3j12GYFh4oO5AucKPsVaiHYFUSbn1vJOSN6IWM3ii
	mM38XevrNRgIeLXlXh1C34Z/KSPm6+DL5buHWse1g98vkbQ1PEQiH1xEPHXZUsfJY488KNy54P+
	7KbqgyNoR7GtVVCgnnA0XyqwygA==
X-Received: by 2002:a05:600c:4e48:b0:4ac:aae6:6401 with SMTP id
 5b1f17b1804b1-4bc0ed3a58emr52248835e9.12.1796824310633;
        Wed, 09 Dec 2026 05:51:50 -0800 (PST)
Received: from gmail.com (251.red-88-8-12.dynamicip.rima-tde.net.
 [88.8.12.251])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e029c81370sm6959768f8f.51.2026.12.09.05.51.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:51:50 -0800 (PST)
Date: Wed, 9 Dec 2026 13:51:48 +0000
From: David Fonfria <fonfria.david@gmail.com>
To: alsa-devel@alsa-project.org
Cc: sound-open-firmware@alsa-project.org
Subject: soundwire: divide error in sdw_compute_params when a codec has not
 downloaded firmware
Message-ID: <axlc9PXKzyaYuRkx@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-MailFrom: fonfria.david@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: BSLO7MUTIPDLY6KFPRK33LJS54E27IKK
X-Message-ID-Hash: BSLO7MUTIPDLY6KFPRK33LJS54E27IKK
X-Mailman-Approved-At: Wed, 09 Dec 2026 16:55:34 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/BSLO7MUTIPDLY6KFPRK33LJS54E27IKK/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Not subscribed; please Cc me on any reply.

A PCM prepare arriving while a SoundWire codec has not run its firmware download divides by zero
inside sdw_compute_params(). Twice on this machine, from WirePlumber, not from anything privileged:

  Oops: divide error: 0000 [#1] SMP NOPTI
  CPU: 14 UID: 1000 PID: 7623 Comm: wireplumber Tainted: G           OE       7.3.6-15-omarchy #1
  RIP: 0010:sdw_compute_params+0x612/0x159f [soundwire_generic_allocation]
  Code: ... 89 f0 <f7> f7 ...        <- div %edi, RDI=0
  Call Trace: sdw_prepare_stream -> snd_soc_link_prepare -> dpcm_be_dai_prepare -> dpcm_fe_dai_prepare

The codec side of the same moment:

  slave-tas2783 sdw:0:1:0102:0000:01:9: error playback without fw download
  SDW1-Playback-SmartAmp: ASoC error (-22): at __soc_pcm_hw_params()

so hw_params() gets through and the bus prepare then computes frame parameters over a zero.

7.2.15 guards the division it feeds (default_frame_rate / default_row -> -EINVAL), so either a
sibling division in that path lost its guard, or the zero is a different field. I cannot reproduce
this on mainline: it is a distro kernel (linux-omarchy) tainted by an out-of-tree and an unsigned
module, so treat the version as a hint and not as the report. What I can say is that the state is
reachable from userspace and that -EIO out of hw_params is what a user should get instead of an
oops. After the second occurrence the PCI function would not rebind (bind stuck in D state) until a
reboot.

ASUS ExpertBook B5605CAA (Panther Lake, sof_sdw, two tas2783 amps plus an RT721), linux-omarchy
7.3.6-15, PipeWire 1.6.12. Full dmesg around either oops on request, pasted inline rather than
attached.
