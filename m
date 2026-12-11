Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EBFE606A31A
	for <alsa-devel@archiver.kernel.org>; Fri, 11 Dec 2026 18:33:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=NA1qNIb+
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id E467260205;
	Fri, 11 Dec 2026 19:33:11 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz E467260205
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797014001;
	bh=T0+NJTZakGS5Y+qi1cIvtuboFq4kcRw4JfA8URL7Ruo=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=NA1qNIb+md9xsGXXTjJpqLys6kvQFsvBW6LAZoqa/Xg4tSXdU8ZUFyzmBArADpVhy
	 gOsfOYmbvPVW9LuEeDDbLncYiIS4wft3u4uATaBG4iYnBo4FIpw1MdsfztD7p/r4HL
	 D3gUGbq4Dr1mQkfOLJqor+P6ukS+U2X/lYDfwybs=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 427AFF804E5; Fri, 11 Dec 2026 19:32:48 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id A89E6F806C7;
	Fri, 11 Dec 2026 19:32:48 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id CAA96F80537; Fri, 11 Dec 2026 19:32:44 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797013964;
	b=mVoGfQavHH8rTMYetGCfOFM8TleTKI6K87Cq9/9Ks26+3xpeSc5EcqF3Lk95Kiefa/bI
	 pdRWGi/1jQQgYLiLKZ/R8Y4kT+tEwaR4gcU4eI/C2wSA9ivEoSCznWsHQI9QLjTjdmGUs
	 qPywExDWinTWtp1LnW0y/4uRvJba3Ip3qFwrqQcwAUhmR2QOBXHB+ZNL1yBbf0Ec2GgwU
	 3agfpTHZpQqKqioAMIyhDjOqXsQLbtYsb612CYjVD7MkRN3xyxsGGXJPRhzYvapB4jw7c
	 BnLFwhEwuna+VYPfdpiHFC7QNFKO018UoGROgGo67rjc6e4Bhrea8lOr6J7AcPAwf/Q==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797013964;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=T0+NJTZakGS5Y+qi1cIvtuboFq4kcRw4JfA8URL7Ruo=;
	b=dokVA5m6WokZRZLE0f5sd2ukizN4xA0SOydEm3XaJcwxDHNlk+atPRH84GOlCAV5ylY1
	 xiDTBOX4YZ9bAtqqlAh082bCZiwzevDSVKfL0f9TBgN8QpjBn6QNEPMgHTgRtwId9u5cp
	 SyHsKkJxlquDeE4leWY6VI2nWbJ3YsaUiz7vBQN3OAZVnvFe0cCwQCWa9mYasrPmxCGzb
	 O8JAAAkMXyLthfinMnlt74eKlTMk5cia/aRKNxqSP3MBa1XIHmJrpKI6vNRniIjCo4OyJ
	 VJwhT4mmz86LJZS4aFTyKlpTNdOImV5WPPXpc/kJTM4fZR4c0ToarZd/iRiqTlj62WQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id 2DADEF8049C
	for <alsa-devel@alsa-project.org>; Fri, 11 Dec 2026 19:32:42 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 2DADEF8049C
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub pull_request - edited <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18f046ad8f96da00-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-ucm-conf/pr/951@alsa-project.org>
References: <alsa-project/alsa-ucm-conf/pr/951@alsa-project.org>
Subject: Add Edifier R19BT support
Date: Fri, 11 Dec 2026 19:32:44 +0100 (CET)
Message-ID-Hash: X5BUZI5WOG7HQPZUGKS5Y43KM73RSU45
X-Message-ID-Hash: X5BUZI5WOG7HQPZUGKS5Y43KM73RSU45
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/X5BUZI5WOG7HQPZUGKS5Y43KM73RSU45/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-ucm-conf pull request #951 was edited from serhii-nakon:

rel: https://github.com/alsa-project/alsa-ucm-conf/issues/925

It fixes enable/disable sequences and volume/mute control mappings

Signed-off-by: serhii.n <serhii.n@thescimus.com>

Request URL   : https://github.com/alsa-project/alsa-ucm-conf/pull/951
Patch URL     : https://github.com/alsa-project/alsa-ucm-conf/pull/951.patch
Repository URL: https://github.com/alsa-project/alsa-ucm-conf
