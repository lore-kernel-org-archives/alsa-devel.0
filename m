Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 904C1606A322
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:54:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=lM3/45jp;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=fuCoaHpK
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 13D7E605F0;
	Wed,  2 Dec 2026 11:54:09 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 13D7E605F0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796208859;
	bh=8S6hHYyEQp+lUHJax5qY157Oce2/REUFWzH01GZDE3I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=lM3/45jplIv3RvalbYSnatoqNzOwtHLWppKuqN0L/ctCMn4MzlwjTGZVkj3XWqYjP
	 3wogfkEsAY8i+C8dt3qvn3j2CVYq91e1nUy3PufyYZ7lRxgDM/RwIPvE8Fa8WQ1IL9
	 TAT21GrYtFjzKmilv+mL2vah61DnzkJYYP/LN0kg=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id C1F2EF80615; Wed,  2 Dec 2026 11:39:12 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id DA204F89C1E;
	Wed,  2 Dec 2026 11:39:11 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 35996F804E5; Tue,  1 Dec 2026 07:03:33 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796105008;
	b=Sv17KpfcZEWsqtRCcf2fOAqOkrUP7vpFXjILSJvBty9ZSxVQeKy2pnrzTqhVzp5buVpH
	 BpmIDt4mjRoUlx5NBJNQvFYj4MY1hXgvYOqSfTDRivI4rqWkJ7PRKZxDmRgSX+POD2GpF
	 e+oJt48z4o82yIxoMDoQ9SKZKsP5F27MDdRv7360T1F5BfanZ9SlemcWIpUhBZDzqYzgP
	 SY0sXi7loQgYAz2tbnRhL2wGNAl4y5VGWYebETGmR6fsoi+5Dc57nPTPuGaF6YCq4kNdc
	 ZNqIF6NmdaPBFfo1NDNJNyxXmfaBpXnI/iJPa78lLj9TrAxTS9LBPnSrWNjDRmDaRZw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796105008;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=8S6hHYyEQp+lUHJax5qY157Oce2/REUFWzH01GZDE3I=;
	b=g+wW/jAG2q7RJw5xwSRNQDOOQeJgxYh+jvu8iuFNH6+gq0yZAfRVcI1yhjIUAdPijTGy
	 j4CNVYyB2hyVTKtFZGpy7zRjCKxhioohVJJi7XdT6BWsFVqIqqulmNgPbob6DX37T5LYY
	 oERYfCGT8J066z5UiSpbiJI52UsiFy49vU7lYB9QVeX1HZe4+y/EQgC/Nye245Y5EYK3u
	 TteexG1VruypnxmcEpm8uZfEMJZunpqQv/nyGGmn+WUwnVkplVEUEvzrhyPp5Q6ttsSC9
	 Rgi/2Jhq8mRgdMZDO5toI/1s97+ak0gsHC9w7K3OzDRt2+rerSrREpzcxT/0He0Dmvg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn
 header.a=rsa-sha256 header.s=dkim header.b=fuCoaHpK;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by alsa1.perex.cz (Postfix) with ESMTP id 1EC44F800D2
	for <alsa-devel@alsa-project.org>; Tue,  1 Dec 2026 07:03:23 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 1EC44F800D2
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn
 header.a=rsa-sha256 header.s=dkim header.b=fuCoaHpK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=jhvmxnQ8xl27SZ6iU1ou0hZhyIqHyRC8Lq
	JSpL7KiX4=; b=fuCoaHpKQmyVPRgeSNMVZXrc8XVCCvCt1Uqxe5QGxqnrbdPOAS
	BLpAP6Q+UKst+Fierqt8up9wYf8OV8MGcXhed1Tvvi/rYcDR3xVsTJuQj1FaqNqp
	btyiXCc9uh1Ar3N0qRsxiIRPEYvNg4bD5wQ3wJSTWUdSdu9twjixhFxoA=
Received: from xuqianhui.ustc.edu.cn (unknown [114.214.184.233])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgBn0yceYw5rl2gVAQ--.485S3;
	Tue, 01 Dec 2026 14:03:16 +0800 (CST)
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
Subject: [PATCH v3 1/2] ASoC: dt-bindings: awinic,aw88395: add the AW88461
 variant
Date: Tue,  1 Dec 2026 14:03:09 +0800
Message-ID: <20261201060310.2982169-2-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201060310.2982169-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261201060310.2982169-1-xiaqinghuan@mail.ustc.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: 3pYKCgBn0yceYw5rl2gVAQ--.485S3
X-Coremail-Antispam: 1UD129KBjvJXoW7CF4kAF1xCryrCF1UCrWruFg_yoW8XrWxpF
	s8Ga1xJFW0qr4xA393ta48Ca1xZFykGFy5CFy3C3W0qF95JasYvr1DKw1DZr47XFn7Ja4f
	GFWvgr95JF4rtF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPlb7Iv0xC_Cr1lb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUGwA2048vs2IY020Ec7CjxVAFwI0_Gr0_Xr1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW7JVWDJwA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIE
	c7CjxVAFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I
	8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCF
	s4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwACI402YVCY1x02628vn2kIc2xKxwCY1x
	0262kKe7AKxVWUtVW8ZwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC2
	0s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI
	0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv2
	0xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2js
	IE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZF
	pf9x07j7yCJUUUUU=
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREHB2sOByIAjwANsS
X-MailFrom: xiaqinghuan@mail.ustc.edu.cn
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: 3RUGCPFD2DYAVKSDUMU5DU5HMCTMWHJZ
X-Message-ID-Hash: 3RUGCPFD2DYAVKSDUMU5DU5HMCTMWHJZ
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:36:04 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/3RUGCPFD2DYAVKSDUMU5DU5HMCTMWHJZ/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

 variant

The AW88461 belongs to the same Awinic amplifier family as the AW88395 but
is always wired to a reset GPIO and always needs an ACF firmware image, so
those two properties are made mandatory for this compatible only.  The part
has no phase-sync input, so awinic,sync-flag is rejected for it.

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
*** AI-assistance disclosure ***
This patch was prepared with the help of an LLM coding assistant.  The
author reviewed every line, checked every quoted claim against the tree,
and ran the gates quoted in the cover letter; the design decisions and
any errors are the author's.

 .../devicetree/bindings/sound/awinic,aw88395.yaml     | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/Documentation/devicetree/bindings/sound/awinic,aw88395.yaml b/Documentation/devicetree/bindings/sound/awinic,aw88395.yaml
index b9abb10942ba..20a74e9d1b76 100644
--- a/Documentation/devicetree/bindings/sound/awinic,aw88395.yaml
+++ b/Documentation/devicetree/bindings/sound/awinic,aw88395.yaml
@@ -23,6 +23,7 @@ properties:
       - awinic,aw88261
       - awinic,aw88395
       - awinic,aw88399
+      - awinic,aw88461
 
   reg:
     maxItems: 1
@@ -60,6 +61,16 @@ required:
 
 allOf:
   - $ref: dai-common.yaml#
+  - if:
+      properties:
+        compatible:
+          const: awinic,aw88461
+    then:
+      required:
+        - reset-gpios
+        - firmware-name
+      properties:
+        awinic,sync-flag: false
   - if:
       properties:
         compatible:
-- 
2.53.0

