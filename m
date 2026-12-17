Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F930606A31D
	for <alsa-devel@archiver.kernel.org>; Thu, 17 Dec 2026 10:03:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=T5eOCF6u
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 1BD40601F7;
	Thu, 17 Dec 2026 11:03:29 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 1BD40601F7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797501819;
	bh=w0raOVVcj4PmmTi36TiB2udgVxTYEWZn4wENHnKM0HU=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=T5eOCF6uz6qBeV+pY7rYY55upo0USTSzGPzU1a+5KVAvQv7b5oxVUs181pYXcltrg
	 KMwzjmuTzM6MVNEI/YtgYI8zsGkF8MG9T4gQJ2KpQ9jsiBnk/q6VnkO56J690IYelq
	 HAaw7TekzGzTWczNZLKNWtSwYAabbpNIhIhBd1os=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 8B39EF8061B; Thu, 17 Dec 2026 11:03:05 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 31582F8061A;
	Thu, 17 Dec 2026 11:03:05 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 19949F805A8; Thu, 17 Dec 2026 11:02:58 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797501777;
	b=ozOJ6D0jd4wvBH/PDTdW+DtwB1kqsK6y7Z30Lk1wEzUNpeAFORM1Td8T7nFGgdujPdVh
	 tZTvRCwkejUJ1+22Q0Tz/n124SSHgMDJq1nPnj9Kv6cq69ILrRuDh1zs+tzxM2GfW6yZW
	 s+BPgdMHy+AB4V1IXTqCB5ijyqjBw5FRX0mHNp0STdHDxhZnajS8mABgiOVaghfRaq0Xp
	 V8vcKAvHAjbt/3qpmxKE1vYJeiXJEHoSFfr/vERveQHRl/Zk4HpfoWIqrjXHkpSUm18fu
	 Gg6YknKy5pGAyB3KBuDj/oiTB5ZJHrXsAFi/UfqQh8541zAtZ272tvxfPz00suF+2vw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797501777;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=w0raOVVcj4PmmTi36TiB2udgVxTYEWZn4wENHnKM0HU=;
	b=EiR15pK+uikaEL5bjWSueKM5Cg2RMw5XyF0jCIz2cWIg2J56u+kj4wlcSZrLJvbVe2eh
	 82Xnrj6g3BWJ+BQd7lbuIwyOvyMPhGO0IuJlwj7392Eh8UwaARSgvlf1EScXYv0M5Ai3e
	 DYuTBEV9+wnjU4iY9Dnp4RmJeQ7NyQdSDGJsk1TMNWqJCS6d8b+rS1cv3yxNzUHTu3Ky7
	 byntzcA1Um/mhl9451N27amgYU0kYe0QthnrCR5DSEuLl7rmgNCYoeJDhoWXPXAIZEz47
	 vmdaU9VkeyIlEipNOjMj4zEd2vCJUXkYqLDSe0iePFgrfPh2ct90wq2CSmkH97HCfGQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id 313A1F800E4
	for <alsa-devel@alsa-project.org>; Thu, 17 Dec 2026 11:02:52 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 313A1F800E4
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub pull_request - opened <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18f20256a2bc4a00-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-ucm-conf/pr/960@alsa-project.org>
References: <alsa-project/alsa-ucm-conf/pr/960@alsa-project.org>
Subject: ucm2: Qualcomm: qcm2290: add Arduino UNO Q (Imola)
Date: Thu, 17 Dec 2026 11:02:58 +0100 (CET)
Message-ID-Hash: J6YER5IOMSOLCQ7TLN47HXETRUNGSKN3
X-Message-ID-Hash: J6YER5IOMSOLCQ7TLN47HXETRUNGSKN3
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/J6YER5IOMSOLCQ7TLN47HXETRUNGSKN3/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-ucm-conf pull request #960 was opened from SuMere:

Add the HiFi use case for the Arduino UNO Q (QRB2210, qcm2290 card driver).

The devices are:
- **Headphones, Line1 and Earpiece:** the PM4125 analog outputs, through the LPASS RX
  macro. They share one backend, so only one is on at a time.
- **HDMI1:** DisplayPort through the ANX7625 bridge on the secondary MI2S.
- **Headset:** the PM4125 headset microphone, through the LPASS TX macro.

The PCMs are looked up by id with `find-device`, so the configuration does not depend on
the order of the card's links. The DisplayPort device is offered only when the
ANX7625 hdmi-codec ELD control is present.

Kernel side:
- Analog playback and the headset mic need the sound for-7.5 patches, already in
  linux-next: ead74c6ae651 ("ASoC: qcom: common: setup fe dais before be dais") and
  48c6e14ddc33 ("ASoC: codecs: pm4125: add compander channels to the RX channel table").
- DisplayPort audio also needs the anx7625 and DTS patches of the "Arduino UNO Q:
  DisplayPort audio playback" series, which are still under review. Until they land, the
  ELD guard keeps the HDMI1 device hidden.

Tested on the board with next-20261127 plus the DP series, alsa-lib 1.2.16.1,
PipeWire 1.6.9 and WirePlumber 0.5.12:
- PipeWire switches between Headphones, Line1 and Earpiece, with only the selected
  output's DACs on each time.
- Playback works on the headphones, the earpiece, the line output and DisplayPort.
- Headset capture works both from raw ALSA and through PipeWire.

Request URL   : https://github.com/alsa-project/alsa-ucm-conf/pull/960
Patch URL     : https://github.com/alsa-project/alsa-ucm-conf/pull/960.patch
Repository URL: https://github.com/alsa-project/alsa-ucm-conf
