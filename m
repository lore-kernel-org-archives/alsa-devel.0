Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D938E606A339
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:51:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=RBvPrD7p;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=e7swjc4G
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 463B960530;
	Wed,  2 Dec 2026 11:51:46 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 463B960530
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796208716;
	bh=xtGnaSyHdMigb3QGoMnl4opq0L0pHKB6HWkkfoYhYH0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=RBvPrD7pO47MsVJb7wDctx+OVyujz4MRZJbhxcwsYgo46ZdLJCCQqeckzmdoxpXpm
	 u158oF7XDsiV83v+Lm+AfHvdSqwTIm9A+YT57lBTa9r4AFdgW0ockf6LsLGhFfnmVK
	 RPFBnNMzr0XamAQZJr9s0AvVuQOCyACl81GoaR74=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id DAA71F89B4B; Wed,  2 Dec 2026 11:38:28 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 361BDF8060C;
	Wed,  2 Dec 2026 11:38:28 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 94776F8053D; Tue,  1 Dec 2026 00:48:03 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796082479;
	b=BCAazXUqky1xfk8M4rDvPxYtsBtQb8rOnJSAntg3Cj9bgd0wqQDgkEM+g8wInXAaFiA2
	 Nyq0Kp5TqyTYJCV6CTwIYrVKOjqxV4JH9g3ux+YXTFb++qph2jm08c9NwklIiFm5DIpQ2
	 NOXlDU0p71+BVdfddFLcLss4c56/uqaHglJlhQCZsvNarTlBVDrNNc72IkLacPw1/6fcO
	 9hKqMuzGI+xWhD6ATwKsKWJtLWCq9OzDZqvukn17O4odahnKJxfi+5asPLSNOqzgvMnZH
	 RX/lz6bMUBBywX4Igpsj6M73GRZ6CKThJDYvJ+6ElYE+/MQ6qv94ybPsxVBnmsQiMiA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796082479;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=xtGnaSyHdMigb3QGoMnl4opq0L0pHKB6HWkkfoYhYH0=;
	b=f7IZ4uKKVKt6/GF3wSsi0pnTIRkv03KcTtb6afMyfj3Ja4RsAvebzS48nxF9cwCmot+3
	 DMbBYgDCqSdmJlt7HFMJcRsmbdKkYivP/zkNtiDUrz3gzIkx5OfbgmmejO5p3OcFij25i
	 bKCcufmUjUkwACjCJv3q/wt+AFMVh7appe0SJVMT5PZHoTQy4XPEPRDp4nTVlpGGoNpFS
	 OwxM84Hoaax5Khmo0tycE/1aP5FXjt+fQPdPDdkoLMc+qkUIas/HaB+htMCSzuv4fsStY
	 nr39cIC4Ln3BzMT4TQlfMDNM7GPIB14xwMR8F6PooGCdwhCAlWc3jVuxE4j/3maUtKA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn
 header.a=rsa-sha256 header.s=dkim header.b=e7swjc4G;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by alsa1.perex.cz (Postfix) with ESMTP id 626ABF800D2
	for <alsa-devel@alsa-project.org>; Tue,  1 Dec 2026 00:47:55 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 626ABF800D2
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn
 header.a=rsa-sha256 header.s=dkim header.b=e7swjc4G
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=5LzH5NsOGnSuAScwscvIkqgLyl3Xmq5b6x
	jHl4YnMH0=; b=e7swjc4GOAKxRAfj4Bn+9AILJWqDoCANYO/T2V9/FzOAooL8Om
	tOQnyeAF8wRG7VElqtfjrvw5F9Hc8n/xB7iubsxa5HGPhxQpmutdjUVAq8C5kJhc
	W43/LAEQmTz5gvDx8M34+po8einkfMOsO3gNlByATiK3FEOuuipXOeuas=
Received: from xuqianhui.ustc.edu.cn (unknown [114.214.184.233])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgD3azAhCw5r_qkTAQ--.3395S3;
	Tue, 01 Dec 2026 07:47:49 +0800 (CST)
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
Subject: [PATCH v2 1/2] ASoC: dt-bindings: awinic,aw88395: add the AW88461
 variant
Date: Tue,  1 Dec 2026 07:47:44 +0800
Message-ID: <20261130234745.1063224-2-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130234745.1063224-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261130234745.1063224-1-xiaqinghuan@mail.ustc.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: 3pYKCgD3azAhCw5r_qkTAQ--.3395S3
X-Coremail-Antispam: 1UD129KBjvJXoW7CF4kAF1xCryrCF1UCrWruFg_yoW8Xr4UpF
	s8Ga1xtFW0qF4xA39aqa48Ca1xZFykGFy5CFy7u3W0qr95JasYvr1DKw1UZr4UuFn7Xa4f
	GFWvgr95JF4rtF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPGb7Iv0xC_Cr1lb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUGwA2048vs2IY020Ec7CjxVAFwI0_Gr0_Xr1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUCVW8JwA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjcxK6I8E87Iv
	6xkF7I0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c
	02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE
	4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7
	CjxVAaw2AFwI0_Jw0_GFyl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1l
	x2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14
	v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IY
	x2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87
	Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIF
	yTuYvjxUx5EfUUUUU
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREHB2sNCfk+7AATsH
X-MailFrom: xiaqinghuan@mail.ustc.edu.cn
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: X6O6HVFHEOUITGQZQ3XN6JYCPRFIXRRZ
X-Message-ID-Hash: X6O6HVFHEOUITGQZQ3XN6JYCPRFIXRRZ
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:35:48 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/X6O6HVFHEOUITGQZQ3XN6JYCPRFIXRRZ/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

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
index b9abb10..20a74e9 100644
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

