Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A9F8606A322
	for <alsa-devel@archiver.kernel.org>; Thu,  3 Dec 2026 22:25:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=NQqH9mTt;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CoIIemoV
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 77EC3602FE;
	Thu,  3 Dec 2026 23:25:05 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 77EC3602FE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796336715;
	bh=FlTAj7zV7DoYuH/vy3tJSybutaraqx4t5CKWWAO982U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=NQqH9mTtrn88B3kNNX8pMi7EdE6ejxg/xw7C6E+/YhjPRX0I/NAWtGVepsQfJh2r7
	 H24My8eeW/TyuSNZlCbygrNjARR3D5nupQ79BeoIKoBOLBYgD4JtfQV5hHSCoacSVt
	 wyFHX1YQpfPnVEJZ241L9afgoQEC/skBhbzR52Vg=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id C4317F805F5; Thu,  3 Dec 2026 23:24:44 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 75E88F805EF;
	Thu,  3 Dec 2026 23:24:44 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id BF7DBF80552; Thu,  3 Dec 2026 23:24:38 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796336678;
	b=LogexCUNxSJtnEKCZ3O9OAddYKmnQIosJZzRSLkfClGFg34r6n+szuiz0kl9Uu3v/zt7
	 Tj2qRcUHqo5dSnAHXGT1sd9u3GOO6+bH1M/gkxL3LaAujHuZ91eWdX/BBliY86R3DjjNF
	 Qr/tzM2Rnd/KKnaqXQkLgSYEYJUoADqHZuTtchnjqNUon+CvMqfX17aRhjBc9Q9Xy5hL2
	 b4krzOkb1OJMTDn/6Hn6RQ+xdEikoEsqyQtD7zM8tPLYsCN+WF8V7T/BroB9M99F2B40c
	 f1qg6BjOVSoQv/JaoD2KlmzX1XzUn/6hFhGD4mCAMw6Y0y0Ll/zk718dRL0tKueyNOw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796336678;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=FlTAj7zV7DoYuH/vy3tJSybutaraqx4t5CKWWAO982U=;
	b=c8C0aHmfe9Aj2lNRDX13eYDpxuffDXqnXKmvRl2yIS2cunikpDsB/lrfnnXAaczOqFEb
	 qfryWwYMS9NJ3VWMGuonWgz4YbLhTBCb9oZOBt3SuH5J8MlUZU66Jc5kD3p1SgymstXIy
	 8XpFdaSdn7Wsfy/6FFblsayxwj9CJ3yXTfXu8OJdyQz/Dkg24ROAQmevROnGGuEPm0Jte
	 tE8PGlv2f4wruPCZ8rkaoYqANsM9zv+z/GAhEP35gCwfVzlC9bqA2+fj7kQTtjVMbGswg
	 svswbLLyqNXMcE23QqQ2cBz01ARLDhiC4PiKBmjsP4m+F11203vln6VgaGK3GAN7utw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=CoIIemoV;
	arc=none smtp.remote-ip=172.105.4.254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 33624F80495
	for <alsa-devel@alsa-project.org>; Thu,  3 Dec 2026 23:24:36 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 33624F80495
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=CoIIemoV
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 52D9E6182D;
	Thu,  3 Dec 2026 22:24:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 370131F000C2;
	Thu,  3 Dec 2026 22:24:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796336674;
	bh=npl74xBPtx5ohxFEtQTkL6PF3kVsjh1t4jK5CtASByk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CoIIemoVF8UZJlWUgX+9Tl2RC6PHz9KvAfZZ16Iq8SW/kN7A/qDHcyMetZ1wGtCPL
	 lw4QSLUDbzUuVtWlAn8LCDlJiSLDN+WYIsLKhNhgT9AvEJAac/s9IZn4Pk1hMi4zg7
	 0gB8saNikjssMbvVonuQIELxay5SByLc+IvnaoJsT2TkTd123t38nIuzaqFPdPTOfI
	 vVQqfkevUvE2VuZY1Klzy1Nrki2ONAj3k9mi/94KZdBZ619QUROn5YdRMSj01yYltx
	 oac2g9OmwRXSZXBYFvugU0q+5uiomW35kik8Ej4wLiWTK407crim/fSX9ZJblIjiS+
	 GXYD5JQTMs2Pg==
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
Date: Thu,  3 Dec 2026 16:24:29 -0600
Message-ID: <179633666758.709212.1879412349721988470.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261127155520.358909-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261127155520.358909-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-ID-Hash: 6FHVU4H2KMXHBSJF2JKLQATW5WIM66FH
X-Message-ID-Hash: 6FHVU4H2KMXHBSJF2JKLQATW5WIM66FH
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/6FHVU4H2KMXHBSJF2JKLQATW5WIM66FH/>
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

[1/7] arm64: dts: qcom: glymur: add LPASS macros and RX/TX SoundWire
      commit: 3625c55003e924a4899cb8038a3be00e52008afb
[2/7] arm64: dts: qcom: glymur-crd: enable WCD9378 headset codec
      commit: a22a0b50b191648cc24d63706d480d2121da4af9
[3/7] arm64: dts: qcom: mahua-t14s: enable WCD9378 headset codec
      commit: 066500bcc1f9d3e68896841d396fc10d8952add0
[4/7] arm64: dts: qcom: glymur-crd: add DisplayPort audio DAI links
      commit: b30a5d44fec3989ed55b53dc863444fb3b0a444a
[5/7] arm64: dts: qcom: glymur-asus-zenbook-a16: enable WCD9378 headset codec
      commit: 53f4e92d1cd9553dda82cfa7a07760cb055ebc18
[6/7] arm64: dts: qcom: glymur-asus-zenbook-a16: add DisplayPort audio DAI links
      commit: a8e134dfba89f48d7db7716093e4373ec460ba4d

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
