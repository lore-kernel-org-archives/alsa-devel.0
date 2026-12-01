Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A491606A322
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:55:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=F8Ex+29m;
	dkim=pass (2048-bit key, unprotected) header.d=machinesoul.in header.i=@machinesoul.in header.a=rsa-sha256 header.s=spacemail header.b=VS9Ug4ew
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 4293860587;
	Wed,  2 Dec 2026 11:54:59 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 4293860587
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796208909;
	bh=phpW+JykNSoPLrUg992YelZ/8DNqtuaQCT6k5flo/R4=;
	h=Date:To:From:Subject:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=F8Ex+29mRp3eHVf5gqOs1gwVaWnVUPVYrL4mjC30M9mdKoBRB3aOVeqVPwnyWDo50
	 EgVd+o9dlA8HNYHiAeiVr4dPuqTWpjDx7GbKoNbN0/9zKFC0a61dGQO/j6q8vfcrGn
	 d73JOfwdGlJf7N5KPTlumj6WjZSiEGSsrtJVjurM=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 14D75F89C64; Wed,  2 Dec 2026 11:39:24 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id C2F33F8071D;
	Wed,  2 Dec 2026 11:39:24 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 4087EF80537; Tue,  1 Dec 2026 13:32:09 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=63.250.43.90
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796128326;
	b=KhrUfx8aSuKZa9tkyEyWFuEOytAZCjkofHKy1hZYETZAbbOZxoIQFfi851A1XT1hYYEh
	 z+Uq4cTfWr01OU8q5O/8wzIimoXVlMwYYtKkrUgaDANoIgB02p2cUfY6j9J//gltb4c4n
	 LxJ0HXImN8d/W6Yo/pUoI3CABJ359XpC3xxAhULPfc60Y+npgTH/S+enr2vPDHxVbFXMO
	 Ms3QluaAz+YCbaUC1rR9XVFb31bgWDATuhPl0gfy6HYklzQWsgSHp7mY+ZdBFsnFxhb8E
	 EbSMwkaWLV4yFLTM5G6kwlvEvQ3TKogfkOofHvzgesVc7DZ2rnDoM+Ym69Jc7785Bsg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796128326;
	h=DKIM-Signature:Message-ID:Date:MIME-Version:To:From:Subject;
	bh=phpW+JykNSoPLrUg992YelZ/8DNqtuaQCT6k5flo/R4=;
	b=jmsJhFQGY/gkADdoPq1T2So0KhNNkNYShGV9lw8+k5TkXZqK+Ypwnzny6LfHIfkYfmch
	 GOYoE0f6X8nuwugmRH59GpkoIkClq3LFaNC2OTi9WoaO0UVtLeZKIdEdyGJmXK1Xw7svJ
	 FSfgnwJUCvi3byS2RB3gBIhdtF1d9d2SJ2s1OFyfZE74GCT+G3AQOS/tGcZI/zMLfu/sJ
	 nXCn9aKLNBZsyFfrM+fZSiFSxRM3ZbUnnxjdM7gz8+rJl8C1ysYez5zX5oFG99d8f2DqR
	 VGy6xn1dYXZupGQ/cPjbNVpwteKaNqVFbNiL1RFeOuiCbSA7PQR4NuEWTGdx4RXmnSw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=machinesoul.in header.i=@machinesoul.in
 header.a=rsa-sha256 header.s=spacemail header.b=VS9Ug4ew;
	arc=none smtp.remote-ip=63.250.43.90
Received: from out-2uec-a90.jellyfish.systems (out-2uec-a90.jellyfish.systems
 [63.250.43.90])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id D4B03F800D2
	for <alsa-devel@alsa-project.org>; Tue,  1 Dec 2026 13:32:03 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz D4B03F800D2
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=machinesoul.in header.i=@machinesoul.in
 header.a=rsa-sha256 header.s=spacemail header.b=VS9Ug4ew
Received: from [192.168.1.19] (unknown [182.70.190.38])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest
 SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jf0cz4dhgz2x9C
	for <alsa-devel@alsa-project.org>; Tue, 01 Dec 2026 12:31:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=machinesoul.in;
	s=spacemail; t=1796128308;
	bh=7FiDBVTFW6IGicW44fuuy4ombtRiCvoAhckNIDug/AE=;
	h=Date:To:From:Subject:From;
	b=VS9Ug4ewl9Zsw9nPM9ijjCekilYwvmAgCVIXIXjC1diLuPKYJIpoSyqjJGsJK2PQQ
	 YmZjIX7e4tzkPm1aDuTHTme9ApUBa3wb1B6sfckqYp+nLrWS2GLVMezVcsEVrXjKE6
	 pfngRC51wlPqgR57nvehdjbK9dCrcZPIOVuURUjGBiDRwK42191OvMPw+fzWF1U1Ij
	 WRaHmBpDL2AmTo/o/Ajx+e+bgbTHRrRKSeUWX4DJRAKFTLE0P2V176jJ1QYyUmvLn+
	 l5nkSXLDHkXbohJpLSvXTdhwKf3JMOh1WoBeWuXYiTxETbLwoTCIJ4WtXcW3ncGUzk
	 mA6LXWDOMNYOA==
Message-ID: <199ff167-125d-436e-9706-db11ca2f8cc5@machinesoul.in>
Date: Tue, 1 Dec 2026 18:01:40 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: alsa-devel@alsa-project.org
From: Bharadwaj Raju <bharadwaj.raju@machinesoul.in>
Subject: Muting mic on SDM845 still captures audio, just quieter
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Envelope-From: bharadwaj.raju@machinesoul.in
X-MailFrom: bharadwaj.raju@machinesoul.in
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: VK22L3P5I2X4YIXH45BEHZ3EA6PDY2W6
X-Message-ID-Hash: VK22L3P5I2X4YIXH45BEHZ3EA6PDY2W6
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:36:05 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/VK22L3P5I2X4YIXH45BEHZ3EA6PDY2W6/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Hi,

On my xiaomi-beryllium device, if I mute the mic (the relevant scontrol 
is 'ADC3', which has capabilities 'volume' and 'volume-joined') in a 
call, audio is still captured through the mic, just at a much lower volume.

I found that if I instead expose the DEC7 Capture Switch as a control 
(in addition to DEC7 Volume which already exists) then change the UCM 
[1] to use those instead of the ADC, then muting seems to work correctly.

-		CaptureMixerElem "ADC3"
+		CaptureMixerElem "DEC7"
+		CaptureVolume "DEC7 Volume"

The thing is I'm not sure if this is really the right fix -- from what I 
understand exposing or using the DECn control in UCM is not exactly 
common (the only example I could find of it is samsung-starqltechn [2]) 
-- or is something more complex needed?

Any feedback would be welcome!

Thanks,

Bharadwaj


[1]: 
https://gitlab.com/sdm845-mainline/alsa-ucm-conf/-/blob/sdm845-phones/ucm2/Xiaomi/beryllium/VoiceCall.conf

[2]: 
https://gitlab.com/sdm845-mainline/alsa-ucm-conf/-/blob/sdm845-phones/ucm2/Samsung/starqltechn/VoiceCall.conf

