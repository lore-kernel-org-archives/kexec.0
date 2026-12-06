Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97AC1606A31F
	for <kexec@archiver.kernel.org>; Sun,  6 Dec 2026 04:15:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FNAFek9o;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=IzrrNXvN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:Cc
	:To:Subject:From:References:In-Reply-To:Message-ID:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Tya6/fbkSuxbhF52/6hrWjFfblZiAekOwZOk/NLc4hQ=; b=FNAFek9o/ur2loXlJ4twIAc74d
	NPVHq5Yj2m54JJ9kaW21ElKkv9ASg97j4UsfIv5/EVk3AXIkeW4PDl4A5SJnM6iV8TmkJV0LqJrCW
	8SAAX/lK7r86UlF1Rx5KxWdW6ybCvHKEqivyzWWtCMoPLgIaDoYKVwpyK5iTFPZAhFBJdQV5LIXve
	v2XMQuAT/44bVTERR24z30wmIEzdW4HqKFWE+4wNZyqUL727L00d9N4EmvEOLTSakDmKvxVdudZai
	v4LAd/SmJuuwT/xNfex2DTnPsBzK8sQoFwoizPoYKo2D5HIjGo3q90nv7LlKH+Wok6Oq5QVm3Fuxp
	YWgPaBnA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa3ee-00000003DAO-1O8H;
	Sun, 06 Dec 2026 04:15:16 +0000
Received: from mail-yw1-x1134.google.com ([2607:f8b0:4864:20::1134])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa3eb-00000003D98-2Pr0
	for kexec@lists.infradead.org;
	Sun, 06 Dec 2026 04:15:14 +0000
Received: by mail-yw1-x1134.google.com with SMTP id 00721157ae682-8b4e2ec4b42so11607077b3.0
        for <kexec@lists.infradead.org>; Sat, 05 Dec 2026 20:15:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796530512; x=1797135312; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Tya6/fbkSuxbhF52/6hrWjFfblZiAekOwZOk/NLc4hQ=;
        b=IzrrNXvNBM5SsLjMPdhe2ZrTA2vPsdjVoyz5h+eWT6kH677MpNbahGkxCimqKqt9HQ
         z5Z6sRcvBpMP/aKQARSDtssatcvPM41F8Obi4xXvDimoI+LYy3Z0/3Bt4mncWxrXheo4
         CQfDZsOlzB8mcme0l0q+fJzYaQ8Sz/EGohgcU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796530512; x=1797135312;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tya6/fbkSuxbhF52/6hrWjFfblZiAekOwZOk/NLc4hQ=;
        b=M9cCHmbBEfp41SrTqq0ZTkVmSrvAi61ANhw9VLov82Bbm1qO9G/6aHeT+7S3C/5qJz
         W4u6NwTsHlMkf+y5OLJRFbQmEoKQA/9ivxajOONw6aceSzPjb15DD/QdQ77Mtg4r/b3k
         +Efjj0097yWK2EWqZgtHlY5IVEs7Acm8z4dj70c7N8xXpfYhqCbU3wNsMvR6UZjIa1Os
         uxIMlo0EocDiK5im/eRwJsgI6p0YkzQk3zMHjod0q+P0DcxzbEHkTq0LNXmnMDZJdohW
         dasi0Q+ZdDy3zeaskWC8a0Y3BCG/sevGBgWKniGt7MOukzRw1NkkulHXIq+ifYIvSbOA
         meFg==
X-Forwarded-Encrypted: i=1; AL+hErH0hq7zKjBbmdlxfyPMZKVzsYMTodLCJTBX+ZE7E7a6VA+cV/84L5R7vLFrpqhiKhIdmUF4tQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uFKsblxxPwo7DY1Smf0KGlUcs//jnhDXFoyu9ZWjJWctglpL+y5
	u2uw6lectaO7P7nbmfPh5flnIfseIypo5aBay1nsjglYzTStU2xLKbF6BNZTbSZ9+p0=
X-Gm-Gg: AZFdTZeenylHqHiEC3lgaAcJrsVApDi4Ua+xcfWuZz+i8l0SyBy8hT4AwNFJiUyR/QZ
	TNMI77dYvLj/YyFSG2E8XRuAmkAcS180diCev+eWd2A4+tWJsBAOct2er7d5oe2WvhMzrNh6vYA
	30xnSW9p+FmX9et0tLVmX34gi5hArYYyf5hBApLU8QYxaYww3HjmAHzXdmu81HMETz2UGPN3+uN
	T+5TMnKvdsSDCFDqkhIVm9H44tGjl5Gd+6S62sVuErpCyBZ0/EAcT2sAEj5QqY6Vk7zP6RnHllZ
	i3Yuw3SQsbkz1avG3h0RQ8c3WKaSaioGDRAcw8XTjEkvfMPZqNR7q9X6+RxSErlGNuFzEZIthjx
	Mn3FzWjV+eCwCGGlFXHLzMef7Lv8w6xWxgFzdoZ5MYbqAFsxMtLGahXk5jLBzssq3B6dK3GLobH
	4nf6kAZkizzKGbo8mKk0YHr255Zgmhko3tWEProFZOLNtEIaQdpptJoFPquuIIT66cT1nqM3t/P
	ckdIvzQVnyZnegTVqCSPjBnZcA2b8HT4GNJShAN28Ej+MBHZU+IYMgFeSZAPswNJv+trcuU8D9b
	6IfJskHJJyc9LCwH2rZB0wYtbexF48Jn5UWdZjwliwneBKcIJtmHBAe1hq6Wy6oiVHNekKCnrB+
	f/MMC6rd+RZnEjs+4TNSJHW2+FZ3WHrfbsLFJKYuL19FT7XR9xEdE0W0lYM2vLRIRSlnp3Ue2Sl
	S7nfevkImRGxL0JplSl+yi/TvZWF97nfZVJDtVdyIIltCk4I88DYq2+9oq5Ujm/KXcUUt4Ouh2S
	l6liQdJ3yr4pvD6yREX8RA=
X-Received: by 2002:a05:690c:650e:b0:8b4:d6ad:563e with SMTP id 00721157ae682-8b660d963dfmr32123287b3.52.1796530512276;
        Sat, 05 Dec 2026 20:15:12 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b66086858dsm29075097b3.7.2026.12.05.20.15.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 20:15:10 -0800 (PST)
Date: Sat, 05 Dec 2026 20:15:08 -0800
Message-ID: <7245c6002eb6c29d2792ac55def190b475f439f5.1796530230.git.chris@chrisdown.name>
In-Reply-To: <cover.1796530230.git.chris@chrisdown.name>
References: <cover.1796530230.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 1/3] kho: don't use is_kho_boot() to check for inherited
 bootmem
To: rppt@kernel.org,
    tatashin@kernel.org,
    pratyush@kernel.org
Cc: pasha.tatashin@soleen.com,
    graf@amazon.com,
    kexec@lists.infradead.org,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com,
    sashiko-bot@kernel.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_201513_647670_335F5319 
X-CRM114-Status: GOOD (  15.52  )
X-Spam-Score: -2.1 (--)
X-BeenThere: kexec@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <kexec.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/kexec/>
List-Post: <mailto:kexec@lists.infradead.org>
List-Help: <mailto:kexec-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/kexec>,
 <mailto:kexec-request@lists.infradead.org?subject=subscribe>
Sender: "kexec" <kexec-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On a KHO boot, kho_init() adds the inherited bootmem areas to the CMA
counters, as nothing else counts them. If kho_init() fails, its error
path frees the bootmem areas that kho_reserve_bootmem() reserved, but
leaves inherited ones alone, as the kernel is running out of them.

Both check is_kho_boot() to tell the two cases apart. That doesn't
work if the handover fails. is_kho_boot() is then false, but the
bootmem areas are still the inherited ones. kho_init() would leave
them out of the CMA counters, and its error path would free them with
free_reserved_area() while they are in use.

Nothing makes that happen at the moment, but the patch after next
does. Test kho_in.bootmem_phys in both places instead. For now the two
tests always give the same answer, so this doesn't change behaviour on
its own.

That later patch is only safe with this one applied, so this has the
same Fixes: tag to make sure that a backport doesn't go out without it.

Fixes: fc33e4b44b27 ("kexec: enable KHO support for memory preservation")
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/liveupdate/kho_core.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
index 15fb892a4412..342099d4dea2 100644
--- a/kernel/liveupdate/kho_core.c
+++ b/kernel/liveupdate/kho_core.c
@@ -1901,7 +1901,7 @@ static __init int kho_init(void)
 	const void *fdt = kho_get_fdt();
 	int err = 0;
 
-	if (is_kho_boot())
+	if (kho_in.bootmem_phys)
 		kho_account_incoming_bootmem();
 
 	if (!kho_enable)
@@ -1965,7 +1965,7 @@ err_free_kho_radix_tree:
 	kho_radix_destroy_tree(tree);
 err_free_bootmem:
 	kho_out.fdt = NULL;
-	if (!is_kho_boot()) {
+	if (!kho_in.bootmem_phys) {
 		for (int i = 0; i < kho_bootmem_cnt; i++) {
 			void *start = __va(kho_bootmem[i].addr);
 			void *end = start + kho_bootmem[i].size;
-- 
2.56.1


