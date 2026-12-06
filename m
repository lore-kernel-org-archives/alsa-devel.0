Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28C91606A31F
	for <alsa-devel@archiver.kernel.org>; Sun,  6 Dec 2026 15:06:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=qXCIP8zo;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F05eSw66
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id A60F16035E;
	Sun,  6 Dec 2026 16:06:29 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz A60F16035E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796569599;
	bh=81YrKF+klAVcjYvQOaY6YsYtfdawOGmbkPNCWpQjA1o=;
	h=Date:From:To:Cc:Subject:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=qXCIP8zoZDd4GKNRl203rbvvW8iLRuvTTHN29FXHbYOX+Y0dXpMWKBf0f/pIi+jVO
	 am2fcRUcORerwdwSxjb6TsT0pQL/pXSOy8jNJ/dWOr8B0hlixUYGwR1PmI6/zYAWRd
	 7ETw+QQGPu6EVYHsM0i8mjGdWaoQakz5jNnG/3d8=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 4F5D3F80639; Sun,  6 Dec 2026 16:05:43 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 8CFBAF8062D;
	Sun,  6 Dec 2026 16:05:42 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 1631EF8055C; Sun,  6 Dec 2026 04:12:58 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Status: No, score=-0.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,FSL_HELO_FAKE,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796526776;
	b=QO0D9ZGGR7j71VHpsLy/4oM7xFGDV5mwibye2i1wC10ZaZ4iLQ4xvfhIw3k34puHN6SR
	 N5yLDeVo3CY7/fWwGWCT4y0bwfcw+BVF6oLH+6Q43NQBZw5z/nmiyVr7E28To/MYKG1kE
	 RpLUHcxGQCa5HHL+yyx22GKaBN27j/4UsQhCzXgrEdY2NcnBVwI9EuNMUdMPPmmm+IxY0
	 STt9AolCF6Jg3ARN8MNqq1Y4C+XIlEb2L3TlTu1KIgLfcF8BPVSKXDicZjyjvvCp7S9wT
	 UaPnyA5mOHwW6FUxAJujHFkl9hDb1RorS1DaR+nOceSRGrSjLLJGHesaCkpbuirniDg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796526776;
	h=DKIM-Signature:Date:From:To:Subject:Message-ID:MIME-Version;
	bh=81YrKF+klAVcjYvQOaY6YsYtfdawOGmbkPNCWpQjA1o=;
	b=sQASWr1kFXQ4OKemM5+EEESoWutAQQ1UEAIu1tsaCKStuTe7ZDaYZ9cV7PylN2wRzebE
	 amnYbaPLU+NRSCqbuoL3by/w0vWXBfwoSV1bih3Pdz2v+7l8RC9mBUX/ra3+QRBAkQRkh
	 Pp1MUJJ0s/JGrGpDICWlfv/hKEXWXcsmI8nAZUl1XaRC03AyqO5PYyLAV3GBWSVZBPj3g
	 mZWgj9vsvXOVFy1/EcJod5SBpmMRb2I8fsWzp3TNXjdqxds4kUFUmd0h2Xq5P02IgbWHF
	 y4gpzOtn5AQI3t+Cf8D2AxgDMq9S8Zx/aOi8OCbj4iS2I06IiqZzaKSe1aUtUyLI/JQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=F05eSw66;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com
 [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 4611AF800E4
	for <sound-open-firmware@alsa-project.org>;
 Sun,  6 Dec 2026 04:12:54 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 4611AF800E4
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=F05eSw66
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bb85e07aadso25356525e9.1
        for <sound-open-firmware@alsa-project.org>;
 Sat, 05 Dec 2026 19:12:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796526774; x=1797131574;
 darn=alsa-project.org;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7tNOKqrJmVxd0koYGTBjrDNlu/LZ1t2p/qtOjfsftqk=;
        b=F05eSw66MtTaqc4BtQ+89PPf3tGj+mgG14xrzF1w5XLCuv38MreFz2J7GsnFrPb24c
         aB6JYQxFN9YINc6e/1KU2IxLPec6l4I1+24LGmIPw7vaBLO6CJhpUXz8z91JAcOKS/g3
         ULxRjiNb1Uq5Ja67GYh+O927uGtZsIki5rW0TSm8zCAQkFm9mmTdMSRgSBRRKlc+gGyE
         7oAUGJ4Vn+0DYzYRy9HHiI7lrD5GRSTmPjw0EvxLGLhT3k7GGHIrUFsuTD1Oaz/sWRjG
         6qzwEX4RFxpRlTqQT/XqoZIetNEmZpFWDuHN53IAwHOCzfPc4mT1GKEQXImXIZwM/4ST
         KkvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796526774; x=1797131574;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7tNOKqrJmVxd0koYGTBjrDNlu/LZ1t2p/qtOjfsftqk=;
        b=lG7RLnD1hItDMWpAdf/uIgJjy66NhoUjS6QhXJ1/sbnJLUvUqAyktUVq90K5HW3pZi
         alyCR5WyosHrascXSRZPooIt6jkl2H8Dfv9BjSwQTurjc2gClr4hcRgMW8xCgoOvBxoI
         l4uxRp3fYRdAMM7wQjOdm59Qd7nY6ZTVh9+k5VXPDu4Wdt/EqMhYm1Xg+nNf/RAm6Evf
         dRNYIJHeNVljwa2oXUya6xmWDia1+iaoCJvoVH/iEYEaWJcacRkyjgKL6uaBHquk10AP
         eyHuKkhzzyGvrLw6d66wYl0kR8p5QtzINQRrTgzRAg6JpgKBtyljHuV3Y2jfYbI9cQ4Z
         Avag==
X-Gm-Message-State: APuU4Z85Qd//hD0MkmCJCQOI5rikDrE6nyYBO260/2Nl42A7hphlIdkV
	8hbyKmhtDFbei+IfzpRgntCb6FxkspDFfGblgJ1PpN9rYJebPzAlP+sCIQBRxiiD
X-Gm-Gg: AZFdTZef5yZltS05MT+HiGCh5kdHJWRK2jK83ajdeobQRVOKH8Bd41VIDZZO7w+Ku6+
	pokxRehigAdwsXBRC8um+yuSorLfIdej8LbvHQgD1vVOT85AeCzG03wsOBW12FJJV10Dqr87hB8
	mSkBIftPW54gemzbUo1Vt+PPLOviCPSh7Lb3JPQJgaqz1b9APyVViCvRbx9xRygPVckGz2IfrXV
	qbI0h/lpZAs7l40R8kO6Dl34cEWKpk77+JkfYKkL80HCPbYWCyvO+UNF2Ht3/cL5A8mQ4jKLv33
	43uDLXxKGLcBliKhXxAmRGOwHUUK4SKpwWrwnD2Ytj4oOW6t/kIerzJndrmfrVZ7nl1TdSSSIvv
	5il3uBegC0eLSCiB5taQrryLUB4odoSOzjamXsuMD0/SqpkT18XKpC5ioutfU5xjpeAvBLadAi0
	3SPfAunIzzD7jhU5M1ErA0NX6wapNL8R1yQzlcs0Wl2RQNE9mcZWHBiVu5VEIdiKvt0SKD+R6y8
	1J83LJtyUsigHRm+RDznDm1ubfDvJ9zXCxehx/h4TDx4q84LypwJWKWvOOmXS8ahXFp1cpv8c3d
	SwKcstIqg80DSCNXoke7S6ZGu7xqF5HttrNXuJ1lnbvwq2hvUjwN3tFhzoLlzvelWSkVLt72T04
	+ak9w2gGLmrFFNPkawAb+dOhl
X-Received: by 2002:a05:600c:502b:b0:4ac:aae6:6401 with SMTP id
 5b1f17b1804b1-4bbeb879cbemr127077875e9.12.1796526773872;
        Sat, 05 Dec 2026 19:12:53 -0800 (PST)
Received: from gmail.com (251.red-88-8-12.dynamicip.rima-tde.net.
 [88.8.12.251])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbf1714d53sm66157495e9.1.2026.12.05.19.12.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 19:12:53 -0800 (PST)
Date: Sun, 6 Dec 2026 03:12:52 +0000
From: David Fonfria <fonfria.david@gmail.com>
To: alsa-devel@alsa-project.org
Cc: sound-open-firmware@alsa-project.org
Subject: [BUG] sof_sdw: no internal speakers on ASUS ExpertBook B5605CAA
 (Panther Lake) from 7.3, TAS2783 reports part_id 0x0000
Message-ID: <axTStG5AvgCTTcqJ@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
X-MailFrom: fonfria.david@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-sound-open-firmware.alsa-project.org-0;
 header-match-sound-open-firmware.alsa-project.org-1; emergency;
 member-moderation
Message-ID-Hash: XG53ZQWW2WTZDKYOUWRZP4GRDJMZ4TCM
X-Message-ID-Hash: XG53ZQWW2WTZDKYOUWRZP4GRDJMZ4TCM
X-Mailman-Approved-At: Sun, 06 Dec 2026 15:05:25 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/XG53ZQWW2WTZDKYOUWRZP4GRDJMZ4TCM/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Hi,

Internal speakers stopped working on this ASUS ExpertBook B5605CAA (Panther
Lake) with 7.3.x. On 7.2.15 they work. The headphone jack and HDMI keep
working either way; what disappears is the Speaker PCM, entirely.

Hardware and software
  ASUS EXPERTBOOK B5605CAA, board B5605CAA, BIOS B5605CAA.300
  Intel Core Ultra Processors (Series 3), HD Audio 8086:e328,
  driver sof-audio-pci-intel-ptl
  SoundWire: link 1 = 2x TAS2783 (mfg 0x0102, part_id 0x0000, unique ids
  0x9 and 0xc), link 3 = RT721 (0x025d:0x0721)
  sof-firmware 2026.09.2, alsa-ucm-conf 1.2.16.1, linux-firmware 20261124
  (Arch/Omarchy packages)

Working, 7.2.15
  sof-audio-pci-intel-ptl 0000:00:1f.3: loading topology 0: intel/sof-ipc4-tplg/sof-sdca-1amp-id2.tplg
  sof-audio-pci-intel-ptl 0000:00:1f.3: loading topology 1: intel/sof-ipc4-tplg/sof-sdca-jack-id0.tplg
  sof-audio-pci-intel-ptl 0000:00:1f.3: loading topology 2: intel/sof-ipc4-tplg/sof-sdca-mic-id4.tplg
  sof-audio-pci-intel-ptl 0000:00:1f.3: loading topology 3: intel/sof-ipc4-tplg/sof-hdmi-pcm5-id5.tplg
  -> Speaker PCM and speaker controls present, audio plays on the internal
  speakers.

Broken, 7.3.6
  sof-audio-pci-intel-ptl 0000:00:1f.3: No SoundWire machine driver found for the ACPI-reported configuration:
  sof-audio-pci-intel-ptl 0000:00:1f.3: link 1 mfg_id 0x0102 part_id 0x0000 version 0x3
  sof-audio-pci-intel-ptl 0000:00:1f.3: link 1 mfg_id 0x0102 part_id 0x0000 version 0x3
  sof-audio-pci-intel-ptl 0000:00:1f.3: link 3 mfg_id 0x025d part_id 0x0721 version 0x3
  sof-audio-pci-intel-ptl 0000:00:1f.3: Use SoundWire default machine driver with function topologies
  sof-audio-pci-intel-ptl 0000:00:1f.3: loading topology 0: intel/sof-ipc4-tplg/sof-sdca-jack-id0.tplg
  sof-audio-pci-intel-ptl 0000:00:1f.3: loading topology 1: intel/sof-ipc4-tplg/sof-sdca-mic-id4.tplg
  sof-audio-pci-intel-ptl 0000:00:1f.3: loading topology 2: intel/sof-ipc4-tplg/sof-hdmi-pcm5-id5.tplg

On 7.3.6 aplay -l lists only "Jack Out", "Deepbuffer Jack Out" and HDMI1-3,
and "amixer -c 0 scontrols | grep -i speaker" returns nothing, so there is no
speaker PCM and no speaker kcontrol to route to. Both TAS2783 instances do
show up as "Attached" under /sys/bus/soundwire/devices, but with part_id
0x0000, which looks like they are being dropped before the machine driver
match and then the fallback function topologies have no amplifier at all.

Question: does this board need its own DMI quirk in sof_sdw.c, or is the
part_id 0x0000 enumeration of the TAS2783 something that should be handled
generically? I can test patches on this machine and provide full dmesg,
acpidump or alsa-info output.

I'm not subscribed to the list, please Cc me on replies.

Thanks,
David Fonfría
