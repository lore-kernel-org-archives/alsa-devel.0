Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBEBB606A32D
	for <alsa-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:58:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=uQBLiQw3;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UAdKeYvy
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 12BA360243;
	Wed,  9 Dec 2026 17:58:24 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 12BA360243
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796835514;
	bh=M8ApbCL2GI5cEwx3uF47GufzXCljB6JSuItPV747C+Q=;
	h=Date:From:To:Cc:Subject:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=uQBLiQw3COs7f1HHhNBIpMWJN/wnVrUkOqewlhpqnlEIfLvZ+oDYdTiZnaSdCkwFJ
	 UA5PHNRIkhQv332QAYE/dbXmIdr6F5towwHkJtSAZzQqXyfKlYJTcZnGD0QWGMkQ3r
	 EYdBBSoWVZO01aloTGMhAOv6ayWOtdCFs+It2qj0=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 0165BF80759; Wed,  9 Dec 2026 17:56:21 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 60E79F80743;
	Wed,  9 Dec 2026 17:56:21 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 9149BF805C7; Wed,  9 Dec 2026 14:51:58 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Status: No, score=0.2 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,FSL_HELO_FAKE,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796824317;
	b=EpXXq6UihwyOqjDJOfIe4rqQ+vifU369ZdskYe+61SNQ2EL5a3JvZBJckXfagHAq3sgn
	 ves8gQ/HQMRxVshPZXk3p1aG3xlVha38XsBH/xGWj9JPIUEx1R1sONgGnBky37+wJd8FF
	 T/TPdUBg6WPHhqHOJlOvkGis+CEiIznNFZzciVYyltGYqFaOnEjZQFlL7MiBA5dfyBWJG
	 K71uep/Cm8uds0vg/S7J/BaBPc0hZZmLF3TgzbXMkx9YPpdfFXFCkjjNjtfT4WMg1D1j0
	 6778OigUxmbZjn6cid4a7+6KNegSwf9k5pAtUZTvDDYZu+w92RtTholyi08zymiogZQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796824317;
	h=DKIM-Signature:Date:From:To:Subject:Message-ID:MIME-Version;
	bh=M8ApbCL2GI5cEwx3uF47GufzXCljB6JSuItPV747C+Q=;
	b=KnvT470wOJVcYhKI0hE5i9C4w5/QSGFJQYSD4ybAxaOImOckUfwtUOeLrPiNpvabhKDF
	 YJK8wzWFVeV7G6VcPsMHmQz8HdRBTUZ5/aEvzn12m84M5Gy4J+7QaP4xBumoj/ob0zYQf
	 sjxlArlH7WjuviLK0iTYCWEJRoQ4HldTyAsQvrR9J34GXJhlftSQ7Gx7zZO3nsHnIx4Nt
	 dpdkQxh2krdO2Cqbw8DxTJB/hJddOp4zO2AA9fq4yaAjyWn903Ej1m9+fLn4gRd4rJmgY
	 k3j1iwu2hBpBmP3mR15BbJTOcepHdebTgUEFczdY8YCx4rD6Tk4m404hHSHJwqcVsnA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=UAdKeYvy;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com
 [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 4907CF80088
	for <alsa-devel@alsa-project.org>; Wed,  9 Dec 2026 14:51:56 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 4907CF80088
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=UAdKeYvy
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4a2d6d01ecbso6173425e9.0
        for <alsa-devel@alsa-project.org>;
 Wed, 09 Dec 2026 05:51:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796824315; x=1797429115;
 darn=alsa-project.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pnAhuhyKc2rj9a3VVkXYS4bRtuBi5FXiG97HRFk5MLo=;
        b=UAdKeYvyy9rPtz6G9MOcjU0lrLCM/ZTC9o+3MOQtGOxJ+yMcFt4heEJ8tR6isuL9sj
         hXxUDpL0AlHbtkB7LUijIzIFBNIA75UxJnzdkzzm1fJgGNq2WW/xkWQwi66M9FoiXvB2
         /yfA16x2+gOIiKxNCy5dUZoHL5/1tfUmruQBDg893/e8h8cNxn0QcjLVMFZcFK2FGUmI
         Ad8PVnqGXdhSjEquqYORGmGlqaTi5kPq9Amp+r+UhTvgDUjFwGOdNeei5HoRJeiFUn9G
         DQf35tFiU0hCrLpYSP6fmw+QPxfwwShLGLNi2j1TMdxZoN+ZI3jfQVwNz3tge1TJallL
         gqFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796824315; x=1797429115;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pnAhuhyKc2rj9a3VVkXYS4bRtuBi5FXiG97HRFk5MLo=;
        b=HxjH3a7JlcMW1KZlaQ4LXbok9GRCCdBa6I358GT8g14cuGDzyHDpY6XHhx2PoZapi2
         3wriBWoEOW1RZNPDfCr8TPEnnR6p16g0dHE5JjT/lrlITDooLT2c9cQ1pPW82iNd4Rta
         V/tAi9AmQhEinTb1WO651euWCl1iDRsa6tzoHhnHHx7DsymLXyoW8gYifdBU28rH6Mys
         DKbLuQmP2vHsrrkqCqX3qMaTml28QotzE6NEf1YQ55eREOUaF7whNtSiA1ErMGVRnQfR
         Q3eO2bW8mTdxH7p66JwNf21KKCwxITh9B6I6OTHA6BK+kMjEg38Tra08lz0CI5x87MBV
         qqHQ==
X-Gm-Message-State: APuU4Z9RYTPn9p4Kp5Va1kCEOIQxsle8dOwV4FqtKHcl/PtAZo/Xndn9
	XN7lne7uczyaF9VvhNEd50CZvRwWmU9rRId/+QEyX9wgswMwFEdjAhIhajZwhmEb
X-Gm-Gg: AZFdTZdnirV+JTB2LLGG9W8S2s0A91ro6zXV00zfFe90Thta/Zj8nu3WCsFVyxokozp
	EEFsVwfQu7Ev6+uE3D6xc5eQoUrTifS6SePOHFspyHnExPOXzZ3A7P1Tga72sMyTPAyzGKDa+9Z
	mO7GfCdxfzCymHd+MCP9k8Ojt1rArLUkC6E1UXdNyLL3N/FvGVNnfs2WxMeF+w/ShM3YHS07TN3
	TyPPXducvCDaTwzAuiqCBEAaPil5LOdKVRCI5MOwN5BbteS4S+WeYGsMJCr93XNmUPlgnuZLD2V
	ZVhqUM1r8ZKmMyyIM/2W99oeA8DI4XkiHDo7bTNYjmnpNUmjQ7R8yEJsg2XIr1Y8+wE/k7JuBHP
	uEO4ZAQImxnr8+TQyIS/iWvrqxQDoXBpgRu3Xo23LF3PkdAcIBHkbfg7wnZ5ejLnF2P+g2fSQBf
	jp4fh12ifOYmPu3cm3v+Wt2/Lqk0UiK8wIXuvMx0feTwhCzoMyaYXqRaEagCPjAlF+W3rX9kzMM
	yjkGVCdbnr200mQxDxNRDR/LR8ifW4y6baQLeOYS2H/0RAbHaAG4obiMjlVsKgWiRyxTfVx0Kgf
	VJrSbCOt+WPSMUQxSeMdAD5zJn/h71/YG32rK/Y43BS7L7UsEqsZG+iSaICup/fSM4DxlAVuaTI
	5VWC1ObxH0HKEUtT6KDc6VVrD
X-Received: by 2002:a05:600c:8b62:b0:4bb:56bb:1196 with SMTP id
 5b1f17b1804b1-4bc0ed40fbfmr55196215e9.23.1796824315109;
        Wed, 09 Dec 2026 05:51:55 -0800 (PST)
Received: from gmail.com (251.red-88-8-12.dynamicip.rima-tde.net.
 [88.8.12.251])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc11d3ee92sm40624735e9.1.2026.12.09.05.51.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:51:54 -0800 (PST)
Date: Wed, 9 Dec 2026 13:51:53 +0000
From: David Fonfria <fonfria.david@gmail.com>
To: alsa-devel@alsa-project.org
Cc: sound-open-firmware@alsa-project.org
Subject: tas2783 on ASUS B5605CAA: assuming SmartAmp makes every init write
 fail with -EIO, while the no-match path initialises fine
Message-ID: <axlc-RGbDXHHebHd@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-MailFrom: fonfria.david@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: K7GUWCDHTD7XNRNKNYYFG7OZNP5BDOM2
X-Message-ID-Hash: K7GUWCDHTD7XNRNKNYYFG7OZNP5BDOM2
X-Mailman-Approved-At: Wed, 09 Dec 2026 16:55:35 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/K7GUWCDHTD7XNRNKNYYFG7OZNP5BDOM2/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Not subscribed; please Cc me on any reply.

These two TAS2783 amps do not advertise an SDCA function type. With the machine-table entry alone the
card comes up and the amps initialise through the driver's generic sequence. Applying the
function-type assumption (0x05 unreadable, assume SmartAmp instead of dropping the endpoint) makes
the amp visible and then fail every initialisation write, so no firmware is downloaded and there is
no speaker at all:

  acpi device:3c: [Firmware Bug]: function type not a DisCo constant, assuming SmartAmp
  slave-tas2783 sdw:0:1:0102:0000:01:c: Found Smart Amp function at index 0
  slave-tas2783 sdw:0:1:0102:0000:01:c: init writes failed, err=-5
  slave-tas2783 sdw:0:1:0102:0000:01:c: Update Slave status failed:-5
  slave-tas2783 sdw:0:1:0102:0000:01:9: error playback without fw download
  SDW1-Playback-SmartAmp: ASoC error (-22): at __soc_pcm_hw_params()

Not a race: every boot with that module fails this way, and the first boot after removing it from
updates/ logs no "init writes failed" and gets working sound. The SmartAmp path runs
sdca_regmap_write_init() with the DisCo board values, which this BIOS does not carry for these
devices; the no-match path skips it and the generic sequence happens to work.

Which layer should own this? If the generic init is intended on a board with an incomplete DisCo,
the assumption should not be made here. If the init path should tolerate missing values instead of
writing and failing with -EIO, knowing which TAS2783 values are mandatory would let me test it.

DMI: ASUS / ASUS EXPERTBOOK B5605CAA / board_name B5605CAA / product_sku empty / BIOS
B5605CAA.300 03/17/2026. Both cases ran linux-omarchy 7.3.6-15; the only difference is that the bad
boot also loads an snd_soc_sdca built out of tree from the 7.3.6 sources. Boot logs of each case and
an acpidump of the two devices on request.
