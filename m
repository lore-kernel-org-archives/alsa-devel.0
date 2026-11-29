Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E563E606A31C
	for <alsa-devel@archiver.kernel.org>; Sun, 29 Nov 2026 00:57:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=OifZpTf0
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 823B7601E2;
	Sun, 29 Nov 2026 01:57:36 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 823B7601E2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1795913866;
	bh=MIQ/HZyqtC/PzXGXANvxqpEFTSNYVDy8rQXV48iYNWk=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=OifZpTf0zvz5lVEYxz5Wsl7QHs4JjtxKmWwEOBY/xDAtQkKu5QAPFG9PfSNITVCA+
	 AxWpatnOjDEGdmBYmm1LUzwGBCbrE2ANa6H+nHYQxWRgnIvyakIRaM2ybB+Oxifp8o
	 H+rJWHONE4uZsa3+vfM93htz3/qQP1KFOkSJF9B0=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 7AD76F805F5; Sun, 29 Nov 2026 01:57:08 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id C17CDF805F5;
	Sun, 29 Nov 2026 01:57:07 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 378C0F80518; Sun, 29 Nov 2026 01:56:59 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1795913818;
	b=JDXp5SgHKyMET6tRXovfVEX9dr87S31RxJPYQGck6Sl+yuM0K7KYHWf0KozDI+DTXhO4
	 bpOqzFmt77HGlNOKk8mqIAyav/cqOWEKX6SU0oYR1uXStmoiKOVmgxVphVhwm20Knsvt3
	 fcH8y7uzHUopxdzC9aDM6J6oqEuPF3eb2kTKRd3QmVdJ9gKOc+HlkzGbYqnKSk6J0q6O+
	 c4aeDMWQSnQQf+wSGfcKqjCDzuQLPNa/fnCpJ4te7l9ngOrahRTVmieAAGErUvZzDofSs
	 6+u/9rOqyMWsdge51q9gxhkcTBKBWL2ipeKrub2uIcxV8N5lxQr6wfu19pqDOLLnf4w==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1795913818;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=MIQ/HZyqtC/PzXGXANvxqpEFTSNYVDy8rQXV48iYNWk=;
	b=WOF0xMOurJlUNIcf6XRV+Tuuv9p1nnYH296o/uQNhpIN14BOF7fWBnEgI06IkobZhV8a
	 ssVad5+Skuh3hMjaJyMq7MJLnTzqKVQhaRqPnBDVEQ+53Z0sae2NJrVQlwpgq4ooszQBb
	 NvtailykAqbyajuwA9vuz/hjjEXP92Y4J5ijY+6JvG9SYx6lEc3pqJvDy7qRVT2v3Mz0b
	 UZ+yF9BCGDGRR52WTaWZQ7YteE5KNN+1EsAonWo8I4OZKjhf6dShqfFsyrjNTkDHHr2Qc
	 KerhoAL6CR2haZE5FlJNgaYTFaCNXggDfPqR5z8oQ3RK4THjOdAYNCYcbLVJRk11vCw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id E41E7F804D6
	for <alsa-devel@alsa-project.org>; Sun, 29 Nov 2026 01:56:56 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz E41E7F804D6
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub pull_request - opened <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18ec5e19cc066600-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-ucm-conf/pr/931@alsa-project.org>
References: <alsa-project/alsa-ucm-conf/pr/931@alsa-project.org>
Subject: ucm2: Qualcomm: x1e80100: add ASUS Vivobook S 16 and Zenbook 14
 UX3480QA
Date: Sun, 29 Nov 2026 01:56:59 +0100 (CET)
Message-ID-Hash: EMON7HZ74Q6PEYQR4TVLWOLK4M23JFO6
X-Message-ID-Hash: EMON7HZ74Q6PEYQR4TVLWOLK4M23JFO6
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/EMON7HZ74Q6PEYQR4TVLWOLK4M23JFO6/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-ucm-conf pull request #931 was opened from birkskyum:

Adds DMI matches for two Snapdragon X1 ASUS laptops that share the Zenbook A14 and Vivobook S 15 audio layout (2x WSA884x speakers, 2x VA DMICs, WCD938x headset jack, 3x DP/HDMI) and use `LENOVO-T14s.conf`.

- **ASUS Vivobook S 16 (S3607QA)** reports `ASUSTeK COMPUTER INC.-ASUS Vivobook S 16-S3607QA`.
- **ASUS Zenbook 14 (UX3480QA / UX3480QAB)** omits the `ASUS` prefix from `product_family` and reports `ASUSTeK COMPUTER INC.-Zenbook 14-UX3480QA`.

Tested on hardware with both models.

Request URL   : https://github.com/alsa-project/alsa-ucm-conf/pull/931
Patch URL     : https://github.com/alsa-project/alsa-ucm-conf/pull/931.patch
Repository URL: https://github.com/alsa-project/alsa-ucm-conf
