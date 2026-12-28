Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD027606A31F
	for <alsa-devel@archiver.kernel.org>; Wed, 30 Dec 2026 16:37:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=BdujrBG9;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=FKKDsxA6
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 2EAAF60286;
	Wed, 30 Dec 2026 17:37:12 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 2EAAF60286
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798648637;
	bh=goxfYqlDl0oG0jqDxfpk52vHgq/FBXtbThjv2OVXzX4=;
	h=From:To:Cc:Subject:Date:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=BdujrBG961SjRh7jeeU32Vq04ORkKwxkJWybag1fUigf9qoqGITkmOV4qx4mR9U3F
	 M71SJyLBvCNDp9nT2w9/JwhccjZnEkW4rZbYry0AiQuVWNjEuHvDNxBKTmB5GBM/sF
	 CNQv7x5Y6wXoWx3kdL5UZde+2K5xOxCUZAFOgSpQ=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 937EBF89716; Wed, 30 Dec 2026 17:32:31 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 2534BF89725;
	Wed, 30 Dec 2026 17:32:31 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id B2F7DF80538; Mon, 28 Dec 2026 17:13:55 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798474435;
	b=m8SkxLxFlitDeP5IrTnWLltAyH+3zfZhBCkQqgb0KZQ/OnE0tRL1FmvnAscvKrvFgn77
	 JAWPe2NB7Vy9uFLlP0WD6QoQL7iLLJA5ythSTtREAo1UzBuLbxU2SpPHcVlWpNLWlQdC5
	 +zQDbA4XYAOG0g2hbRsxBwPb7XPvJPhild0Pi37nlNyQE6YDbah3ks4SgJo0H0w6YfQcU
	 8v6wsyfrRpRwE95kBQCfxtSkDXk60S01khvnI4EU3X+SC87RI/jM1yjF965fAqAktrDnv
	 C6Epx5bznQe1WhR7/zIUBRrg6bqhC8SY79wil22Hq9Bfojb/dx2qJm6JOOXmtMh4OKg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798474435;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=goxfYqlDl0oG0jqDxfpk52vHgq/FBXtbThjv2OVXzX4=;
	b=EDZDfAJvtt5Q7nqtydKeCjvRIiIzqPcRU2JYds/szxpNxVkFiYHhfu9FXnmBFAMQNfEx
	 enm4NqKIrn8eZ7sd52qnZHXmctcYdrI9If2f78gJ66JDlFtqPRHV63KuzbxSTsrFetpcw
	 /KfodpX34SFbtL54/EL6MIXiJq4YFHRAfyfcQ2F0FfcXbDZ2ocA2jqbKxdQTm6Y7A27s3
	 r0IQiu49BZ7M95T4S/gzeMs0r1UE2SapO4yIDihFO/x7stTy2Vq9X0jbDbCPlGpjhQfe1
	 pY29scWQPZrxg86+NEqpkiOR+N1zSqjtm/at2W7rliElteMTAMOm0duGhaMoiXPKceQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=FKKDsxA6;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 13C2EF80169
	for <alsa-devel@alsa-project.org>; Mon, 28 Dec 2026 17:13:51 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 13C2EF80169
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=FKKDsxA6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=goxfYqlDl0oG0jqDxfpk52vHgq/FBXtbThjv2OVXzX4=;
	b=FKKDsxA6HYYjC6l9uIhCZjgqp50Aheuv+PMRugztZW6nxyl0s7IYBRIuR1VWS4
	nHm1aReDOR1cviQjTf0flzGlf6IDaJ0WdtyPRCCmIufGb5T3/fjBJg6PGD67el9u
	Vb0TBv74P55f1+cz6mRmuihQBHIkmHhzBw7IJhsuPUOGc=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgAHOX64ijJr4AsNOg--.3472S2;
	Tue, 29 Dec 2026 00:13:45 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: vkoul@kernel.org
Cc: yung-chuan.liao@linux.intel.com,
	pierre-louis.bossart@linux.dev,
	srini@kernel.org,
	david.rhodes@cirrus.com,
	rf@opensource.cirrus.com,
	linux-arm-msm@vger.kernel.org,
	alsa-devel@alsa-project.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 0/4] ASoC: qcom and codec fixes for SM8250/Y700
Date: Tue, 29 Dec 2026 00:13:43 +0800
Message-ID: <river-v2-03-audio-cover-20261228@163.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: PygvCgAHOX64ijJr4AsNOg--.3472S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUseHDDUUUU
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6xo4PGsyirohFQAA3o
X-MailFrom: riverzhou2000@163.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: DZ67LY24B4NBP24FPCKEVLXVD3H5KBG3
X-Message-ID-Hash: DZ67LY24B4NBP24FPCKEVLXVD3H5KBG3
X-Mailman-Approved-At: Wed, 30 Dec 2026 16:31:48 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/DZ67LY24B4NBP24FPCKEVLXVD3H5KBG3/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

This is v2 of the River-authored series. v1 was missing
Signed-off-by and had checkpatch issues; v2 adds the
Signed-off-by, commit descriptions and checkpatch style fixes.
checkpatch --strict reports no errors, warnings or checks.
Please disregard v1.

This is a corrected series containing only patches authored by River Zhou.
The earlier mixed-author series was withdrawn.

ASoC: qcom and codec fixes for SM8250/Y700

Testing was done on Lenovo Legion Y700 Gen1 (TB-9707F, SM8250-AC)
with Linux 7.3.11 and the corresponding board support.
---

