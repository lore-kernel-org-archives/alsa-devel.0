Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A5CD606A32E
	for <alsa-devel@archiver.kernel.org>; Fri, 11 Dec 2026 15:10:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=UUqpV8K/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L8o+xqel
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 35C1C601FC;
	Fri, 11 Dec 2026 16:09:58 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 35C1C601FC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797001808;
	bh=pZxkQSiIBqh7/Jqtzc0UqDsJ7bUKZzcc/pYoxLHzqB8=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=UUqpV8K/pcXCL1JC9cHr6qD561eEgGBktk5JOp03X0DM88mHK8SDfFEmZBxxvhbkz
	 1IwFe9A+rwphU/avXAzH/a8B1RZANqSj0LO4RaG0b+9ko/6oy2THMpabH2iAbTjLyM
	 tioB1oUqkyGqAK2kX+EchJWLGYHacr1cIl4f2MSQ=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 8E553F80589; Fri, 11 Dec 2026 16:09:34 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 149EBF80589;
	Fri, 11 Dec 2026 16:09:34 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 43D5DF80537; Fri, 11 Dec 2026 16:09:27 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797001766;
	b=CeYS8TY8QWWFcXf83PFNMz/73XsbYfrCHM93PFot4SRtp+eH+YhA72hJgMi1Z+fEP+Bd
	 +p/L+M5GEKkgEio5zucjE90MDT7OiuPBL7GX27tTnNBVvGc2IW+Ne9XE9mJN8i5ytVrqO
	 iZACKu1OLLKC0wlv9munaZvH/m+NsVYIHmzsNqUptUT4nDfIgdc2YvIobeVhY3hO+//nc
	 i+g7lxHn5arbplgNLT++Qu0FSenkDyFfHSWNoiTzLh9lKFBMfBTD/2roJeUBUv+fegs4L
	 L6zG7xHQUU1S4SsnhrLYRgT3S7LvrNYkWexK7fQoXyYXaCXWMbk8BW4j/qqPMX7+x+Q==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797001766;
	h=DKIM-Signature:MIME-Version:Subject:From:To:Date:Message-Id;
	bh=pZxkQSiIBqh7/Jqtzc0UqDsJ7bUKZzcc/pYoxLHzqB8=;
	b=Me/rrjF7ZOPFatnPR6MuoCwBB32Kt1nXQEt7zDNcLXieiSHMYdprYAbbietqlwdZoTYy
	 WVvAQZ8Eu/DsucMFVlSe+HQ5fWk9Wq/vJChu9jpqS00alAvUNpDss0E8Bjo9wNteDeuic
	 qxaWHEEF74QLbOrwPVIzuRC7uD+aisVKtDQAYokq7Y3OO2j0IsDZY2xDs3K7Od3ymCJ9/
	 qKkjaGS+O+fQMsh4uJX10DEixyqcwbatmTQu/Own2Zv5ludYuAtyakU2LDD2BPVAGvNNv
	 oaSNw5cXKrm0P6wewLc3mUQCzngdQqTvzdwwtEXtpE9TrR9XatN8EOSSvVGqOl/gV/g==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=L8o+xqel;
	arc=none smtp.remote-ip=172.105.4.254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 518DDF8001D
	for <alsa-devel@alsa-project.org>; Fri, 11 Dec 2026 16:09:24 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 518DDF8001D
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=L8o+xqel
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1FA1E636D3;
	Fri, 11 Dec 2026 15:09:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 158E21F01563;
	Fri, 11 Dec 2026 15:09:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797001761;
	bh=S+aYbalvIYpMfGi85iNwOG33GgHjPUk2NavNpA89RGM=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=L8o+xqelC683Kyxz6J2T4eJ4l6pvGzKcgTrwin4f0uJTBspjTbPlz1PbIo0bwytnt
	 +jq0GJh7JXKp+qUlTQ6XruShJXxHC1s+XX8ZlL6jyxGO2CjRG1eW6ZiWP8ybsb8JeK
	 7cvAnYn3ZYsFgq8wHF8K/aYX2lTyPWNZyQxz9dS3Cus9bDHEn/Wy0W+17KqeBboLjZ
	 a4hpycO1mYTc7sPqmsGBFr/imjDllU6Hx7D8ZKcgFasxe7VqlFgmCmya4DkkJ/JW3m
	 +HOFpfR27C1x02RUB/ydGJU+aC9pB7yJ1rqQlCBGZ3Fd2BjowVsS0BMjMc3hk5hLnS
	 tsEQ4lLq/iCUw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] ASoC: rt721-sdca: Disable HP impedance sense on
 shutdown to fix pop
From: Mark Brown <broonie@kernel.org>
To: jack.yu@realtek.com
Cc: broonie@kernel.org, lgirdwood@gmail.com, alsa-devel@alsa-project.org,
 lars@metafoo.de, flove@realtek.com, oder_chiou@realtek.com,
 shumingf@realtek.com, derek.fang@realtek.com
In-Reply-To: <20261211074223.4190855-1-jack.yu@realtek.com>
References: <20261211074223.4190855-1-jack.yu@realtek.com>
Date: Fri, 11 Dec 2026 15:04:00 +0000
Message-Id: <179700144066.5704.684925649063275753.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=489; i=broonie@kernel.org;
 h=from:subject:message-id; bh=pZxkQSiIBqh7/Jqtzc0UqDsJ7bUKZzcc/pYoxLHzqB8=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJlhORKlm5rz83kel9jm/xpdrVv5YsbujqTdovOu7z2z
 ZppP2fEdJSyMIhxMciKKbLEZXG/rC95vYbv4MI2mDmsTCBDGLg4BWAiWlIMfzhnmsuX6yvP/DSR
 c8a6PQtuHlimxn88WilW5lLP0zPWpdoM/wOmve9UWhu8R+V23KzkMG3NJJ9UI/8b/h13tzAeWlg
 owA4A
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB
Message-ID-Hash: EKYC2YXAJPHILO646V25ZTZDW3RT6EKK
X-Message-ID-Hash: EKYC2YXAJPHILO646V25ZTZDW3RT6EKK
X-MailFrom: broonie@kernel.org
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/EKYC2YXAJPHILO646V25ZTZDW3RT6EKK/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

> A random pop sound can be heard during boot. Avoid it by disabling HP
> impedance sense (BIT(10) of RT721_HP_AMP_2CH_CAL1) on shutdown for
> RT721_S. The bit is enabled again by the initial settings at the proper
> time.

> +
> +	pm_runtime_get_sync(&slave->dev);

The modern thing is pm_runtime_resume_and_get().

> +	if (rt721->wf_id == RT721_S)

We could check this before doing the runtime PM resume, the value should
be cached.

-- 
Mark Brown <broonie@kernel.org>
