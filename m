Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA6F4606A339
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:42:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=gvBRjbmN;
	dkim=pass (1024-bit key, unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=K6mCXksz
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id CAD3C60402;
	Wed,  2 Dec 2026 11:42:23 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz CAD3C60402
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796208153;
	bh=b7CxaEwhBAzhq0+wlRi7j385LvPaimJokNr+sl95SRE=;
	h=From:To:Cc:Subject:Date:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=gvBRjbmNEmLV96DP6Wsvlm/GAwkfaJTTDX+dT+hV25nXlbiYjWvTa6z6G8sqYXf/0
	 3Xz0STGiqVSrUcVwz9pW9OENkfjiA/SHyXY73CA/1w3gf0R0+MatjVIDhez2CwSzzL
	 MJW010YjRBv4C0nGGgYQAcES1pb1zUZPTyAEoKvg=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id EC9C2F80856; Wed,  2 Dec 2026 11:34:55 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id EE85AF8988A;
	Wed,  2 Dec 2026 11:34:54 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id BC8D3F804D6; Mon, 30 Nov 2026 16:28:58 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796052535;
	b=Ca/LY6R+eQOgz+heu8RTobp1i96oOErrKejeASJ2W6hX8rgRSgkR+6AAkmDNE7P7/RZj
	 VH3hzrkblNTdMj8EVZS1SqR/98UiE2WoPTd3pZtOMAwCoGGNpG11KDoAuNlbEd0elasd4
	 22BIBeo539tKqh6Qb7eBLxs9raKiAILlA+6qkzuXKFLHaV9QOO3HkNrZTMvvWH6r9LAvY
	 Zt27wNVVOgwMVlMGAhkytPN7dTGKg3ixWO0o4guhYqa7y8y49rpgayEHBAKIG4c5Tmvl0
	 LEYhyLMtepAwLv5G66ouWVVR+ERNzds8Vn2PRAXrctpPmmR7BXQ4xwL99oGU5JMF8tA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796052535;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=b7CxaEwhBAzhq0+wlRi7j385LvPaimJokNr+sl95SRE=;
	b=Ibi3wFV1c5jSYfFr8Ba7JoVvItIpBOwO1KKYLIagL+CRgwwuWjIv0DsJFaqY+zr52/+L
	 9zw4r7L/90WFbgfV+BWMTxN46c7SLLcIXfpZ19xcpbdhzjZvXxho+g3XjuhAkfF9SThJ1
	 Rs4vU6ygJv56z/5AAuxLxJ7bzMspmICbckzIIZld1dadIgaQcfDR1iShkkAFhQP14awwd
	 P0O4WOs1gtcTyicEFoM8SiDNPXN2NHeGmZ/cMP4EvRzgUPL5rLtsfI66jd4pXgmy0Sb9P
	 OmDm/Sn92Oqh6tU8RSd4moEdZfcAIISAI4okR0Rj9upuhPMKBNihA26cWAz4YXK4oKQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn
 header.a=rsa-sha256 header.s=dkim header.b=K6mCXksz;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by alsa1.perex.cz (Postfix) with ESMTP id 47FE2F8025F
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 16:28:51 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 47FE2F8025F
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn
 header.a=rsa-sha256 header.s=dkim header.b=K6mCXksz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:MIME-Version:Content-Transfer-Encoding; bh=zRig5Lpmg3
	eh+m7DtqTcKaB/TZBgAVM+8aoYOHWU+AQ=; b=K6mCXkszSe+lwNVkCA37Nx3+4S
	IqB0x/WiIOn2+AeWzg7H/qMu1x4gDaNrzYZl2nApK+BA2gv9T3lWDO/dasZgfbJC
	Rt/A2xg2CO41r42zrUYfIDhP/4m615qYEPwaCKhDX71um8e2RjW9l1lYnOiVCQSg
	bo+JYy28i57QumcsE=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.184.233])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgDHSD0mlg1rbRQSAQ--.1304S2;
	Mon, 30 Nov 2026 23:28:39 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: broonie@kernel.org
Cc: lgirdwood@gmail.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	wangweidong.a@awinic.com,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] ASoC: aw88461: add the Awinic AW88461 speaker amplifier
Date: Mon, 30 Nov 2026 23:28:36 +0800
Message-ID: <20261130152838.979263-1-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: 3pYKCgDHSD0mlg1rbRQSAQ--.1304S2
X-Coremail-Antispam: 1UD129KBjvJXoW7WrWfCrWfuFW7GFWkKr13CFg_yoW8uw48pF
	s8Wa98JF1DGFWfC34fJr48ua4FyrZ3JFW3KFn3ta4jvw15XF10qryjyw45uFWUGrs2yF13
	tFWag3s5Ww45JF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvCb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Ar0_tr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwV
	C2z280aVCY1x0267AKxVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC
	0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr
	1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4IIrI8v6xkF7I0E8cxan2IY
	04v7MxkF7I0En4kS14v26r1q6r43MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r
	1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CE
	b7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0x
	vE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAI
	cVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2Kf
	nxnUUI43ZEXa7IU56yI5UUUUU==
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREGB2sLZCEIpAAvs3
X-MailFrom: xiaqinghuan@mail.ustc.edu.cn
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: K4YQWT3XP7KZR4GCXKQOVQQSUCU3KIWX
X-Message-ID-Hash: K4YQWT3XP7KZR4GCXKQOVQQSUCU3KIWX
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:33:10 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/K4YQWT3XP7KZR4GCXKQOVQQSUCU3KIWX/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

This adds support for the Awinic AW88461, a speaker amplifier of the
AW88xxx family that is used as the speaker PA on Lenovo TB322FC (SM8750)
tablets, where two instances drive the left and right speaker.

The part reports PID 0x2308 and is tuned from an ACF firmware image, so
the existing AW88395 device library is reused for parsing and profile
selection.  It differs from the other family members in two ways: it has
no sample-level VCALB backup register, so the startup ramp is done by the
driver itself, and it is always wired to a reset GPIO and always needs a
firmware image, which is why the new compatible makes both properties
mandatory in the binding.

Patch 1 extends the existing awinic,aw88395 binding, patch 2 adds the
driver (Kconfig + Makefile + sound/soc/codecs/aw88461.c).

On the tablet this driver is what the everyday kernel uses for its two
speakers: both instances bind (i2c9, amplifier@34 and amplifier@37 with
awinic,audio-channel = <0> and <1>), the card registers the two
components aw88461.9-0034 and aw88461.9-0037, and it exposes a
"Left Playback Volume" and a "Right Playback Volume" control (0..1023).
Playback of a left-only and of a right-only 1 kHz test file returns
without error and leaves no PLL lock or amplifier-ready timeout in the
kernel log, and both volumes and mute are honoured.  The device-tree
consumers for the tablet travel with the board support series, not with
this one.

---
Qianhui Xu (2):
  ASoC: dt-bindings: awinic,aw88395: add the AW88461 variant
  ASoC: codecs: aw88461: add the Awinic AW88461 speaker amplifier

 .../devicetree/bindings/sound/awinic,aw88395.yaml     |  11 +
 sound/soc/codecs/Kconfig                             |  13 +
 sound/soc/codecs/Makefile                            |   2 +
 sound/soc/codecs/aw88461.c                           | 547 +++++++++++++++++++++++++++++++++++++
 4 files changed, 573 insertions(+)

*** AI-assistance disclosure ***
This series was prepared with the help of an LLM coding assistant.  The
author reviewed every line, checked every quoted claim against the tree,
and ran the gates quoted above; the design decisions and any errors are
the author's.  The same disclosure is below the tearline of 1/2 and 2/2.

-- 
2.53.0

