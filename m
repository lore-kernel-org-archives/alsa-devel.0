Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C186606A31D
	for <alsa-devel@archiver.kernel.org>; Fri, 11 Dec 2026 18:28:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=M5k/VkuZ
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id F262960203;
	Fri, 11 Dec 2026 19:28:16 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz F262960203
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797013707;
	bh=UR8KmJE0ok7xUG/mpBTPHop6gVTDLL62hsNn1Egb3s4=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=M5k/VkuZ176hCPcvhToMOGwYsxj14Ui+0oOEYF19PVcXcBjvyLupm1UOMGa880gQp
	 adWf/OpvTgCfp/9mitJld+rCCHK5cRKQDxAZ6H6Oiv26+jYBfGtUm8Pc9Z6k4+Rt3u
	 DDUHxL5iscGVHRVssAFZ5ZhNjuCwey52+ZUq/hhU=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id DC203F806CA; Fri, 11 Dec 2026 19:27:53 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 33E66F80589;
	Fri, 11 Dec 2026 19:27:53 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id AB3CAF80537; Fri, 11 Dec 2026 19:27:47 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797013667;
	b=jd+pkwmXYA9kiqLTaftPZ4IU+QU5jZQlggl6eeIo6CdlDS2iIZWMdPkqUj0k6y5ifk9w
	 ZvzNd3niq1GMMeaSxFRFPT4lB9Rqybbyg9yefBaxdg72sHCLWJNEdf7unI0l8WyAybk50
	 1NldreZXB3CWVWPUXx5alGQoBOzd042Th366lA6fixz6tu6Qra+fA6nZLdOZqkgFF7kzP
	 WZQpBhch7OTFz5GC6l2JQzRoppg47W54U8MgeIuAHYtDXtn+ydJLftldLqMKSQOzoi4k/
	 0ioaW6M3uJ4MTgI0bzEotXw5xqEfLzzicPPwf+/Hr7tlV2ObRsFJQjwl4zxeEEzpZ9A==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797013667;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=UR8KmJE0ok7xUG/mpBTPHop6gVTDLL62hsNn1Egb3s4=;
	b=TUsoxSIOnVADDwgNP48q0xn0/hOZV9gZT0oKfL9w+vxUDkwGDerZSXkskLlotAsTmZX8
	 mUkx+fGwiY88KKCxJdMQoLhB5st+mJBkChZH02vcc0WtFM3vJDxoix6CH6C4A4/erI17c
	 gjnGsvnftf6OlcqmtDpbsUNQjysbO7aKhyysk15CQ3XQn8GsCVD0rRdmmEtYXDz+lh90p
	 ICrH0MGhJvg/EWuNlzjH7HX9Pfthe7eIlhKcQOd/On8r1S37rghUGhrp5doyiLhPu8Dfn
	 ABSJllHz9h1VdShyUdW9HwxoWCEFFKSQbwCglqtyrbSTn5kGqBkWx61lvCrRp0YwOFQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id 01382F8049C
	for <alsa-devel@alsa-project.org>; Fri, 11 Dec 2026 19:27:45 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 01382F8049C
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub pull_request - opened <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18f046686c96cc00-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-ucm-conf/pr/951@alsa-project.org>
References: <alsa-project/alsa-ucm-conf/pr/951@alsa-project.org>
Subject: Add Edifier R19BT support
Date: Fri, 11 Dec 2026 19:27:47 +0100 (CET)
Message-ID-Hash: CT7W3OVO36KNK2G5ZBD46DFJ66WD2OO6
X-Message-ID-Hash: CT7W3OVO36KNK2G5ZBD46DFJ66WD2OO6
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/CT7W3OVO36KNK2G5ZBD46DFJ66WD2OO6/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-ucm-conf pull request #951 was opened from serhii-nakon:

rel: https://github.com/alsa-project/alsa-ucm-conf/issues/925

It fixes enable/disable sequences and volume/mute control mappings

Request URL   : https://github.com/alsa-project/alsa-ucm-conf/pull/951
Patch URL     : https://github.com/alsa-project/alsa-ucm-conf/pull/951.patch
Repository URL: https://github.com/alsa-project/alsa-ucm-conf
