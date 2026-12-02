Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CB33606A683
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 22:48:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=HSrZlc3P;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JURYMOHx
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id F0C95602FA;
	Wed,  2 Dec 2026 23:48:17 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz F0C95602FA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796251708;
	bh=QKsBgbypn03jCkcCo/PMnxlBh7Qhdot+M8hglNAMfB4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=HSrZlc3PqKjuH7whGe4FB1yfh3nrxmm2PQCOyXh7GDT7YKLVAIY7YGpHhFDvRKqDD
	 p7LuwrRB4DCxOHT/mLFkotowpot4fhIxOHDLAbQEdsBGxbUKrSTOGQeEG27pPV6oMt
	 KMW/4OvOd61zJ2PenouJUv7tPylI3djWstB3wSDA=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 7B3CAF805F8; Wed,  2 Dec 2026 23:47:56 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 5D1A3F805F9;
	Wed,  2 Dec 2026 23:47:56 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id F2923F804B4; Wed,  2 Dec 2026 23:47:49 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796251667;
	b=Ey592uCwZ8f9vaE/mi35N/DHT5O8SNy64KlC3ie6/jAKtBCsaQKCDkiH83U7lobRRfGI
	 IFgJUkU+YKZRABnDcCoa/BQRaTh8LY9/0njBNB0NyNABbKm49BqKVYBWwEc2pu665L8eq
	 YeB9AjU9id1spYBeq8WNPJA7yme3hJsb3ZwJMZg39PL9Af7NgXnWsRvESIWmz8Zi9EguP
	 vZ6GynwdxgjQciTRAmJjZl8zByqJRAieSaaTRUYBJ6/rjfaQTwWZDNqPRjUjcd8jiJXzR
	 BuhElIlUNBJaiQCwErOjI7Ofb0jBvyEFdEm5jfValrpTl1/qNi7z277pcNnlivwFlSQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796251667;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=QKsBgbypn03jCkcCo/PMnxlBh7Qhdot+M8hglNAMfB4=;
	b=lfKbFK6eLKkqq0StTc39K2uqEN+GYE0HlUhWfFwSTcbOoM15AODOVz+Yp44JmGTBWRK/
	 paAC9PD5o3eQmzmMGkZJE/0fqT2Z5oIgaGQeG9XbH5lHchelQXU5WxVKsFtW2A3hxhGha
	 wfChyfrKHtO/BE0GDJ1qUMIpHzrp4u181S9ABjSpRJYTR2gIptT8ANqxw3qSvpmOgCYrj
	 0/BOf2gsOWaLW/gO8nm8yCaOH4voLXiL23+rIKnf/f0Uf31GDf8YiDcErEfR8JJJiygh1
	 JAPS4juU3quwUrg0xdi5cL/3jBQhnEX4EQmqvjqsyUzRn5IKM9nD8nSg0FtMI6mnarA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=JURYMOHx;
	arc=none smtp.remote-ip=172.105.4.254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 0DEF3F8001F
	for <alsa-devel@alsa-project.org>; Wed,  2 Dec 2026 23:47:45 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 0DEF3F8001F
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=JURYMOHx
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 78FF462484;
	Wed,  2 Dec 2026 22:47:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43FA71F0092A;
	Wed,  2 Dec 2026 22:47:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796251663;
	bh=BCYEVxVIpm6VzbNoCZkqN4tdQSr8VkOzG3vQWv3ZO1Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JURYMOHxtFxnyxECWrrIgH61nlsgSli2CStcKJVwGY58OycUV8hBx5xMjIWdNLP6G
	 iPHWSQVQCdiBxUpe6I9Uch4KphkpzqclMfg4zj0L+KzqA8lA+Tnb11qfx9Uok3v4DO
	 njM7qvtdbMGHzuzXXieHvBDVrzqtrprv5UvymUr3jzf8P2DERpTVka4r0PrPebl51x
	 ECx+lpySNuXZOg6h2xJcXY5jwwvjdsQhLj7b6aE7txpSbn31gcLPlUOgRYbbFRYihg
	 V3h04LNGHMf27BRu8GDHM5XygIvgibVZTNa73EMRxjpJx79CtdFIEgo1xUrnFS0W2n
	 Nn3NiMK5V0rWg==
From: Bjorn Andersson <andersson@kernel.org>
To: konrad.dybcio@oss.qualcomm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	Abel Vesa <abelvesa@kernel.org>,
	Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	alsa-devel@alsa-project.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: (subset) [PATCH v2 0/7] arm64: qcom: enable WCD9378 headset and
 DisplayPort audio on Glymur boards
Date: Wed,  2 Dec 2026 16:47:20 -0600
Message-ID: <179625164021.296460.11741841288081271642.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261127155520.358909-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261127155520.358909-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-ID-Hash: 57OB2ROHSYDOW2K6SMDFQ23XIWYLGQGD
X-Message-ID-Hash: 57OB2ROHSYDOW2K6SMDFQ23XIWYLGQGD
X-MailFrom: andersson@kernel.org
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/57OB2ROHSYDOW2K6SMDFQ23XIWYLGQGD/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>


On Fri, 27 Nov 2026 15:55:13 +0000, Srinivas Kandagatla wrote:
> Wire up the WCD9378 (Tambora) SDCA headset codec and the DisplayPort
> audio DAI links on three Glymur boards: the reference CRD, the
> Lenovo ThinkPad T14s Gen 7 (Mahua) and the ASUS Zenbook A16.
> 
> On all three boards swr2 is the SDCA primary and swr1 is a DATA-only
> multi-master dependent (lanes 2/3); playback and capture run through
> the LPASS RX/TX macros.  The WCD9378 SoundWire port-shaping arrays
> live on the SoC swr2 node in glymur.dtsi since every Glymur-based
> laptop uses the same codec wiring.
> 
> [...]

Applied, thanks!

[7/7] arm64: defconfig: enable SDCA class driver and WCD9378 codec
      commit: cf58c9bc9519563bc429b37a5bc6345428ed6df9

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
