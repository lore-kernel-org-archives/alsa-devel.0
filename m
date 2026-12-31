Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9226606A31F
	for <alsa-devel@archiver.kernel.org>; Thu, 31 Dec 2026 21:46:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=vPrhMet4
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id C522B6020A;
	Thu, 31 Dec 2026 22:46:21 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz C522B6020A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798753586;
	bh=wuS7HgirlN4HDQokLRlhGqT/C1/XFsmPSHoFpP+4sPI=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=vPrhMet4/WKZbeMr0S6+xlogKkbHGZCRMn0+E3R1HimQoJKts3EGsqLwsY3+oDiLh
	 1A2m3/fxgvtFJzebe0Z823KcSinsWuXi960CqDz6XoTmZRiatpxBO7ZwXUOidq/ss2
	 CcqtgB8OC8UcRYSOGJhxVwUIVNqtWhD7pu+okKgA=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 0EC2BF80606; Thu, 31 Dec 2026 22:45:57 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id C5D3DF80608;
	Thu, 31 Dec 2026 22:45:57 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id BDF6DF8053D; Thu, 31 Dec 2026 22:45:53 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798753553;
	b=HVeB22fnxnHuRlb/krHrrlffLgtXT1mbndI5qEFV7f8Y1/d6vSeQeDu4Ht5Kj3eAvmdy
	 rrCio6+EkDHFEnvxfajyO/6gEe1zUU5gnEyZ6Ikp+smv2IdKjftrTy9TOD9C/c9sJt7TP
	 fyda8yQvGrh+o0ZvER2mVCmjt0sCDY4QztZ05jQnbKGL2Oa1pHLpe9WIj1beyTdOtOaSE
	 JkMB0zx1oHg8VTMuZEIv/yy0QE5/k4861CV4ZhPyTSqExDMCurkRdgII8sIGrOK2MZM4v
	 g1m6EOzK5EcyxJlQaCdVZ5uQHqfYK43Hx4BdaD3ZDna0aWMTAvR7N/qXcy9RK02JX8w==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798753553;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=wuS7HgirlN4HDQokLRlhGqT/C1/XFsmPSHoFpP+4sPI=;
	b=hQXAxpwDizUG5oUsWS3caAf8SIOIktVqfHb9+KWEY4Q6jju6EXplrRf40+uPvYgusEEA
	 Cyd1Bnhkp5bd61s0bFVt5S5oEVCWBcUXLNj7/RdFDnsKi3DscNGnW8I8BYbbkOm730KFd
	 99+bH6/9APXKbdDXmFKWYTs+SIEtK+oPFA4RqCV9tsgYGwGeQOHIDdG++lji9zm146Ogr
	 I8KX6e/251gm34PmrOJRCD1yoWf+AJewprfwcajygFXifbrS1F6Jy/yu7BK2nJCldux+M
	 T6HEVGlcoP9UKYfRgQ8uImXbDTaxVuogVzCClyGlBsr2ulCbFTNVCwiAAAdjeotDZNg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id 05C58F804D6
	for <alsa-devel@alsa-project.org>; Thu, 31 Dec 2026 22:45:51 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 05C58F804D6
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub pull_request - edited <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18f674d30ef4b000-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-ucm-conf/pr/986@alsa-project.org>
References: <alsa-project/alsa-ucm-conf/pr/986@alsa-project.org>
Subject: ucm2: USB-Audio: Add ASUS ROG Strix X670E-I Gaming WiFi (ROG Strix
 Hive) profile
Date: Thu, 31 Dec 2026 22:45:53 +0100 (CET)
Message-ID-Hash: SDRID5SUTBCXF6G3FDPWXVZFAJVTP5DZ
X-Message-ID-Hash: SDRID5SUTBCXF6G3FDPWXVZFAJVTP5DZ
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/SDRID5SUTBCXF6G3FDPWXVZFAJVTP5DZ/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-ucm-conf pull request #986 was edited from Johnex:

Adds `alsa-ucm-conf` UCM2 support for the ASUS ROG Strix X670E-I Gaming WiFi's external USB-connected ROG Strix Hive DAC/amp (`0b05:1a7a`), moving it out of `Realtek/ALC4080` into a dedicated `Asus/ROG-Strix-X670E-I-Hive` profile with `Headphones`, `Mic`, and `SectionDevice."SPDIF"`.

### Reasons for change
Previously, `0b05:1a7a` was matched by `Realtek/ALC4080` instead of using a dedicated USB audio profile, which caused several issues:
- Mapped microphone capture to `hw:${CardId},2` (non-existent on this hardware; capture is on `hw:${CardId},1`).
- Left `Mic Capture Switch` muted (`off`) by default.
- Relied on `Headphone - Output Jack` and `Mic - Input Jack` controls that stay off on this device, preventing PipeWire/PulseAudio from exposing the `HiFi` profile.

### Changes in This PR
- Moves `0b05:1a7a` out of `Realtek/ALC4080` into `Asus/ROG-Strix-X670E-I-Hive`.
- Maps `Headphones` playback to `hw:${CardId},0`, `Mic` capture to `hw:${CardId},1`, enables `Mic Capture Switch`, and omits the non-functional jack-sense controls.
- Adds `SectionDevice."SPDIF"` on `hw:${CardId},1` with `EnableSequence` and `DisableSequence` controls toggling `PCM Playback Switch`, index 1 (`numid=16`).

### Validation & Hardware Testing
- Validated UCM configuration with `ucm.py one` (`Headphones`, `Mic`, `SPDIF`) with zero errors.
- Verified `alsaucm` device transitions across `SPDIF`, `Headphones`, and `Mic` states (`numid=16` is `on` for `SPDIF` and `off` for `Headphones` and `Mic`).
- Used a **Sharp MD-MS702 MiniDisc Recorder** as a S/PDIF DAC monitor to verify TOSLINK playback, Bluetooth-to-S/PDIF switching, and levels, everything sounds perfect on Sony WH-1000XM6 over wire.
- Confirmed PipeWire/Vivaldi stream output at 0 dB with no hardware attenuation on the optical path.

### Hardware & State Capture (`alsa-info`)
[alsa-info-rog-strix-x670e-i-hive.txt](https://github.com/user-attachments/files/37065235/alsa-info-rog-strix-x670e-i-hive.txt)

Request URL   : https://github.com/alsa-project/alsa-ucm-conf/pull/986
Patch URL     : https://github.com/alsa-project/alsa-ucm-conf/pull/986.patch
Repository URL: https://github.com/alsa-project/alsa-ucm-conf
