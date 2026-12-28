Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F040D606A31F
	for <alsa-devel@archiver.kernel.org>; Mon, 28 Dec 2026 06:46:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=K6H26dvW
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 3941E601F9;
	Mon, 28 Dec 2026 07:46:31 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 3941E601F9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798440401;
	bh=0OVBx5jzuI378LSyf7wruw4Yu5NyYUvxgjO6ZssUcII=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=K6H26dvWDuUcHd9Hq27KBgAEEaX5ZRP/neb6JQ/j9eTnR0UmogLjg8JXnEDABhngD
	 9Ii5pzLg+ELPczMjibjUpkuDXK4Oe1XHttlnLiJkNX65oXY9yhusgDaACggCYCueL5
	 XB8Tjt+FVN66MWCAMPF1ZgJjZL3P3fRVu0aIOPw0=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id D924AF80600; Mon, 28 Dec 2026 07:46:06 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 94B4CF80603;
	Mon, 28 Dec 2026 07:46:06 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id DAD71F80538; Mon, 28 Dec 2026 07:46:00 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798440360;
	b=IHjWpI/8deLG/j7LRZ6ID2GIhHog0NXq4lTz8/nbnol+QRLiNuLysCfN0wGxBeMHy+O0
	 fM0Xg1eeBLUCT6+IUGisgEaGCxovbHiM1p8OOiNgX3gALU16Ia5BkQcW4PMPWUN2HwNdo
	 9JwEfbBdMp0HhuJEaMwxZuoCEoCFzAl8eAVHCuEPhWCt6mT6rgdecYWaswknMWLqNEiJg
	 L2kHocS65sJOCB0l0z7cYMeQQ3HPRcojw1HRcf9NGK5TyExwbEyddBDlApcHcb1/wRGxS
	 ZhFiYVcThrVj4weLrjLGyeHtiiM3ezOSi2LjMVdcNYZWay8xhKePbZSXee43s5aJGLw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798440360;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=0OVBx5jzuI378LSyf7wruw4Yu5NyYUvxgjO6ZssUcII=;
	b=lIO02RcdEa6pA6l3sQqLJaExYFY9IM5LdEabFmqnYVGrbh1I1pJVr7WEp3XkDiu0atgB
	 qEJ+MtH6br0V9RFJbpmnR8QVz2ez56Ka6YntpRQUu6GIX6ZqplYR/dQRz/YhnwnWM+uw4
	 Qr3fHeQQ7CLCXaD8CEOyKOh5X3f2HkRf50ZX1YjVkZfcfJz2SEgJBBYHCXPN85Qv1O0oo
	 E5QAdgO2b7nWirQWNj2zHUzp3LJUtkfnpMs6DJNTt+daMFaY75oyiS+W1V6eDNXf+jzqU
	 zS6wdGMODvmxXsZ8cpzQ1nD2ZYb5v4r3Pqeg5UjApPrOCqyr7rQxHF8IP7zwdTyGLbw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id 33ADBF80169
	for <alsa-devel@alsa-project.org>; Mon, 28 Dec 2026 07:45:57 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 33ADBF80169
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub issues - opened <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18f557f9ee660a00-webhooks-bot@alsa-project.org>
In-Reply-To: <18f557f9ee44de00-webhooks-bot@alsa-project.org>
References: <18f557f9ee44de00-webhooks-bot@alsa-project.org>
Subject: HiFi profile leaves 'rt1318-1 DAC Switch' off on ThinkPad X1 Carbon
 Gen 13 (LNL, rt713-l0-rt1318-l1), speakers silent
Date: Mon, 28 Dec 2026 07:46:00 +0100 (CET)
Message-ID-Hash: DQVXWPOWFRFJTVTVNKAFEZORHVPMLLN2
X-Message-ID-Hash: DQVXWPOWFRFJTVTVNKAFEZORHVPMLLN2
X-MailFrom: github@alsa-project.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation;
 nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size;
 news-moderation; no-subject; digests; suspicious-header
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/DQVXWPOWFRFJTVTVNKAFEZORHVPMLLN2/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-ucm-conf issue #980 was opened from ntropia2:

[alsa_bug_evidence.txt](https://github.com/user-attachments/files/36912856/alsa_bug_evidence.txt)

As far as I can tell, this is not a desktop or shell issue, I reproduced it with the compositor's shell killed; not the SOF topology, since the control exists and works when set by hand.

Disclosure: I've asked an LLM to advise on how to report the bug because this is way above my expertise.

* Machine: Lenovo ThinkPad X1 Carbon Gen 13, 21NSCTO1WW, Lunar Lake
* Card longname: LENOVO-21NSCTO1WW-ThinkPadX1CarbonGen13
* Topology: sof-lnl-rt713-l0-rt1318-l1-2ch.tplg
* Versions: alsa-ucm-conf 1.2.16.1, SOF firmware 2.15.0.1, PipeWire 1.4.2, WirePlumber 0.5.8, kernel 7.1.8, Debian 13
* What happens: selecting the HiFi profile sets Speaker Switch on but leaves rt1318-1 DAC Switch (the rt1318 amplifier) off, so the internal speakers are silent. Setting it manually restores sound. It reverts on every profile change.
* What should happen: the HiFi Speaker use case should enable the rt1318 DAC switch.
* $ ( amixer -c0 cset numid=52 on,on
pactl set-card-profile alsa_card.pci-0000_00_1f.3-platform-sof_sdw off
pactl set-card-profile alsa_card.pci-0000_00_1f.3-platform-sof_sdw HiFi
amixer -c0 cget numid=52
amixer -c0 cget numid=11) > alsa_bug_evidence.txt

[OUTPUT]
    numid=52,iface=MIXER,name='rt1318-1 DAC Switch'
      ; type=BOOLEAN,access=rw------,values=2
      : values=on,on
    numid=52,iface=MIXER,name='rt1318-1 DAC Switch'
      ; type=BOOLEAN,access=rw------,values=2
      : values=on,on
    numid=11,iface=MIXER,name='Speaker Switch'
      ; type=BOOLEAN,access=rw------,values=1
      : values=on

Issue URL     : https://github.com/alsa-project/alsa-ucm-conf/issues/980
Repository URL: https://github.com/alsa-project/alsa-ucm-conf
