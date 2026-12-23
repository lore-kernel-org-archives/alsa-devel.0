Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4521E606A31A
	for <alsa-devel@archiver.kernel.org>; Wed, 23 Dec 2026 12:39:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=XO1q0mQG;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NEvcWZDL
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 20429601FC;
	Wed, 23 Dec 2026 13:39:46 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 20429601FC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798029596;
	bh=S+N1YI5AX0uyao+9QL93TAk4+xIbjgvNYw69jIySvrE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=XO1q0mQGJPXUwrEteRmr1X/v9cTmROQm+rSRBl/dPbM7bxnhGDFxPDRGOEsyW5s8b
	 3JH/VwkcttDlIxP3s0LceDhEc+h0DsPB3ODPM7G6nm4dyzYotVM1Zu8dktDWQMGD3Y
	 +uYpwxod2Bvx6SPH6uwGnha1EOQTWXDNYiCM3RNs=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 99F45F80617; Wed, 23 Dec 2026 13:39:22 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 78625F80617;
	Wed, 23 Dec 2026 13:39:22 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 807B6F80549; Wed, 23 Dec 2026 13:39:17 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798029556;
	b=eQEXLcPshUMUwRFPjEqZrwtBoOiFcX3ZM12aPDfSqPvOqsJCevQ5lRpfN7jg+MpNhwb3
	 3Rf6abYFitVmzMyfEeULIQ0OVh/HqZEurTV+VNezFgwC7qXpm2nBCsaguJ+ZtZvu7q+T9
	 EGAceMlFIx6NVYR1ZyO4k31uzP7YVPxDWxeLfOz2ho4QCP2C2AVHGB100xVaIuS9hdc3a
	 e3eB/UUV8twzaSe1hoIupuVzBPF6nGBeYCZWbJOIc5YPwujK8TK98xpZz2EyKWJjXZK6v
	 icVeyV5kRkd5IdgQIMW0qDHlINYwphEg9XueZa1IWUutc9R1MLo4dCX6fGOmRpBlH3g==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798029556;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=S+N1YI5AX0uyao+9QL93TAk4+xIbjgvNYw69jIySvrE=;
	b=VtGbOvYdjGwJaIBAmMJZvc6x1KjWJbVtcBPOIWk4j+kZm0kdIUH1qPQeutICex1tqyn1
	 MzQGWWQhyfMoRkJ3FH0QvFf4WAfEgcefaMEK/wtyGrauZ3xyS/xEXbqpf2sHGkKn1J6/b
	 6+JK7F30iQC/cHs9LGEDizDuAwhmuwDSkIldRVgOuPyjTkknF0IQ+vS/1hOrqZDMMaLVu
	 JE1Tpsy4ddvLfpNLvhj+5GoRE+87R95Y/kodLEgxQG6acOENP++59XPY043Tnh1wj0vmp
	 9WmyyprDoAvS8fzj+rrtbozAulCgk4l9vWdSvhwmMa7xAvhRXPGleN564JYLRx1eMOA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=NEvcWZDL;
	arc=none smtp.remote-ip=172.234.252.31
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id A36C5F80246
	for <alsa-devel@alsa-project.org>; Wed, 23 Dec 2026 13:39:15 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz A36C5F80246
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=NEvcWZDL
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 45C4E42EFC;
	Wed, 23 Dec 2026 12:39:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BB6B1F00AF7;
	Wed, 23 Dec 2026 12:39:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798029552;
	bh=NCpVumuUM7UWY32jKvHrmZGFgLkw840ZwBuIEJB3i0k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NEvcWZDL69wr57X7AxOzQSN2+xzURRYoCpGhddz/38UegM6iMgsJ7VqBbexAV+CXj
	 Hx+U1rc7xPpt7KqbCyhb9MoYHNgZajhsAj8eEfKMtzC+843XrOmq/TwEShHzjyS5P9
	 q9hNNmXHNILtmkApI806j24rJD6U8G5Q2ebeU32bA6M8vj1wmo5D0q1jL/ML4rrpX2
	 tyyWscDj6qIwRY5m9UPNBB+KpdSw855NvEt1LCYW7dqkJLRcoQsNnSL+/JcGQAfvv5
	 tYy+z4aZCW59MX6oIKDQjpa7RsPbYwX19DL0/o+/QEqWiGYpFPzxzjqr+3q4jmXMUp
	 QAaH8v8/hV8Ww==
From: Sasha Levin <sashal@kernel.org>
To: Denis Yakovlev <mfthesun@vivaldi.net>
Cc: patches@lists.linux.dev,
	stable@vger.kernel.org,
	Takashi Iwai <tiwai@suse.de>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org
Subject: Re: [PATCH AUTOSEL 7.3] ALSA: hda/realtek: Enable bass speakers on
 HONOR MagicBook Pro 16 2024
Date: Wed, 23 Dec 2026 07:39:10 -0500
Message-ID: <20261223123910.1591270-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221200857.70700-1-mfthesun@vivaldi.net>
References: <20261221171316.1184659-701-sashal@kernel.org>
 <20261221200857.70700-1-mfthesun@vivaldi.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: 442CU75GSNPRTHMEYA4MEVQIY7WSPXFL
X-Message-ID-Hash: 442CU75GSNPRTHMEYA4MEVQIY7WSPXFL
X-MailFrom: sashal@kernel.org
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/442CU75GSNPRTHMEYA4MEVQIY7WSPXFL/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

On Mon, Dec 21, 2026 at 11:08:57PM +0300, Denis Yakovlev wrote:
>Please take 5cc1749b5f154 ("ALSA: hda/realtek: Drop unneeded DAC override for HONOR MagicBook Pro 16 2024") together with this backport. It drops the unneeded DAC override and corrects the speaker descriptions in the original commit.
>
>af53cdc10cdea is optional and only needed for headset microphone support.

Added both, thanks.

-- 
Thanks,
Sasha
