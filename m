Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E683606A682
	for <kexec@archiver.kernel.org>; Wed,  2 Dec 2026 06:32:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=M4rNXDkK;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=a80G2xTV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:Cc
	:To:Subject:From:References:In-Reply-To:Message-ID:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SimF+GAhTqrH3hiQA1b3EwLbwofgMd+AYHgPtSGiX/s=; b=M4rNXDkKINf5ISPSWJrLSvUdbM
	5kffvJkM78IbF9tbnycrH0pKbaSmvZxISg6TgsLeEQ+vYPe77s6RtYyir6WSxxTK0nQ0w/rdNWNgc
	530vj7ZDTS/eITFc1xnj1XPxS82R7+b2I9I2LHhhi57tC2ZCx9a5oTlUXgc69Qm8FnDV5xqtaXuw9
	SCiZiEGY+dwVYV2QVuo6U6RafNvYzC0NW5YlTSpajF4rZWJxjACylsm5V05s/f7yvR5dEAY/tK8xk
	KyKj9ETqbx0DCM3zKcuVIbJhMYyZBIhUE1qaveNVxmnps+zksMvR+arISYI0Ve8MQrIf0jRTPAI5P
	WM6OnMbQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYdt1-0000000AP3V-3Kr8;
	Wed, 02 Dec 2026 06:32:15 +0000
Received: from mail-yw1-x1136.google.com ([2607:f8b0:4864:20::1136])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYdsz-0000000AP2H-0JmZ
	for kexec@lists.infradead.org;
	Wed, 02 Dec 2026 06:32:14 +0000
Received: by mail-yw1-x1136.google.com with SMTP id 00721157ae682-8b4d543b6b6so77466997b3.3
        for <kexec@lists.infradead.org>; Tue, 01 Dec 2026 22:32:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796193132; x=1796797932; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SimF+GAhTqrH3hiQA1b3EwLbwofgMd+AYHgPtSGiX/s=;
        b=a80G2xTVaRDYlWHg3z0aJLHbR8HmY5TiseYBhGMuZN275etyI1af7afD+KwyhGSuEp
         nl4eY2u0/29H1ueh3FOFQE2JPA5u5RsZWFsPjGdXBnvPiAM221Ybe2F3RlBUccABIg23
         NU8w95RM/S5TGWD+NPoSx75uXQ7Fnpzlqoni8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796193132; x=1796797932;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SimF+GAhTqrH3hiQA1b3EwLbwofgMd+AYHgPtSGiX/s=;
        b=mc4QRAm02wq9odHOYQdqHefPGBN8LFmM3FMG5URuczDKICeaXH5H+ShCAktqRdDoIm
         5NC6z+5oVrb58c+mzSvYCOZiszSWag49UKrc9Y+5WF03UDfInob0YOI6q+87W/njXZab
         E1MD+6fw0crf9nRjovxqYcc0lwW/2xiZeBKl1Wn1/tyky6pfW0uwJM6cad3gb8ohfCk3
         cmmJQ50Fzl/BltkSDPG8qJ04+IxXXGVpNqk7jVypsca7JStpvj8/Va9uXF8M97Av65LS
         qUmqFE1a8znsqPEWbXpz+xoPawxD9vD8XVYKMwoYt8BwzIdClgQrsEgGmu7zsiRNZnT1
         P6KA==
X-Forwarded-Encrypted: i=1; AL+hErGdy7rcnY6X8HDgsg0rpOsfLmS7MB3t5XSBkNMrarCrx5YZJtoT/3Vr/BWnV1ZZ1QBJwZkOWQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z/UqD/ahcyE996iAToZzieIY6F7CiArxJNTeFqKG4QxHKU+ANEV
	gQ8kDyHURyqKqvFz4wPey/nau7WXxsL+LrR3oA/blohApFW8uLue6Mj6KgWFhujDRdY=
X-Gm-Gg: AZFdTZdDoToP/Qk5kQdOS1o3DsIrD5Bsxlvt9SnA3u+nfCGM/GYkhUSLXKFtFZ1lqOd
	e+EI7ZpC2Zhdqa1FAiAH0uv07y/SgJZOp5x6BA63pVpdBwRbUEH67hvAjF1SwHwlzQAZivENQWG
	RaO9Rr/IefFYv1ROaN19wVP5XnfdcTY8yr3ZXlq/G/smpdeOD3F8LmjjG9e8Qg2cN+Qd3pxvtaj
	jNpHQJ3px87dHeubeGN57cgpHF3wu1uR0YE7kw/BR1fGKRwHGNQE9yFr0weZd4pPu+eqDwyZv27
	xuFLbJHB9af2AHLdBhX7SRlISafga8mXEUjKM1Y3bmpnX+fSy55FzIxmJHn1dfISOYnkXT9iTpM
	MsFhne0eVC4FW5AAyiTT7ddk3Z8wx1piW+bLW46+iRQDfHHuRl3uGjD9/ufFD081WGTNt18bWJ5
	eQ/ROYHsGN+j+9Cetls1IYF5t4pRH3/uxH6hMmJfbdwieac3oMSnSgGJlPG0PK2r6hyDsRSPQV5
	pi9r0R2wv1CCyc748dRFpzPnPvcgO4Eu7uo55SZYVZHH87fRrQAYbKG1+UyZDG0wc80z2Qa9wKT
	O2fZv7LEHO+SScMalYzEETMKIYgMrqdNzu68FnBOh+mWDOFw7cxQS7db1JkJHSGa1auhFmS2MgQ
	yC2CKHbBqe+6IRy/c1KQPmnnLqOrIm7oRDoOVWtjJqlL8objZfEx1ybnSHeVVLE89QpwQDtu8Xh
	VTMClRpzQNSVGzRnIcvw9Q4W9QPSyYG5d+ezVPr0I2YXB5Ur6H3S8QSfpMcAo/JM/RDbLwqiB4Q
	rpiCa4OMoZxupdYFrLX4iM=
X-Received: by 2002:a05:690c:6f91:b0:8b3:4db3:ac8f with SMTP id 00721157ae682-8b52031bb93mr137617327b3.11.1796193131830;
        Tue, 01 Dec 2026 22:32:11 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b52028d160sm155712227b3.10.2026.12.01.22.32.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:32:11 -0800 (PST)
Date: Tue, 01 Dec 2026 22:32:09 -0800
Message-ID: <ac61194cf889a29d390438b68ee9fd30e28d468b.1796126791.git.chris@chrisdown.name>
In-Reply-To: <cover.1796126791.git.chris@chrisdown.name>
References: <cover.1796126791.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 1/2] kho: skip bootmem setup in kho_init() if bootmem was
 inherited
To: rppt@kernel.org,
    pasha.tatashin@soleen.com,
    pratyush@kernel.org
Cc: graf@amazon.com,
    kexec@lists.infradead.org,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_223213_121798_C92F9A7F 
X-CRM114-Status: GOOD (  16.32  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On a cold boot, kho_reserve_bootmem() reserves the bootmem areas in
memblock, and kho_init() later releases them to the page allocator as
CMA. A kernel that was handed its bootmem areas by the previous kernel
boots out of them instead. kho_init() must leave them alone.

kho_init() tells the two cases apart by whether there is a handover
FDT. That doesn't work if kho_mem_retrieve() fails. It clears
kho_in.fdt_phys so that KHO users don't treat the boot as a KHO boot,
but the bootmem areas are still the inherited ones. kho_init() would
then run init_cma_reserved_pageblock() over memory that is in use.

Nothing makes kho_mem_retrieve() fail at the moment, but the next
patch does. Test kho_in.bootmem_phys instead, which is what
kho_memory_init() uses to choose between retrieving the handover and
reserving new bootmem areas.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/liveupdate/kho_core.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
index 15fb892a4412..43ecef317cfd 100644
--- a/kernel/liveupdate/kho_core.c
+++ b/kernel/liveupdate/kho_core.c
@@ -1928,10 +1928,16 @@ static __init int kho_init(void)
 	if (err)
 		goto err_free_fdt;
 
-	if (fdt) {
+	if (fdt)
 		kho_in_debugfs_init(&kho_in.dbg, fdt);
+
+	/*
+	 * We've booted from the inherited bootmem. That means this kernel is
+	 * already using it. As such, leave it alone even if the handover is
+	 * dropped later.
+	 */
+	if (kho_in.bootmem_phys)
 		return 0;
-	}
 
 	for (int i = 0; i < kho_bootmem_cnt; i++) {
 		unsigned long base_pfn = PHYS_PFN(kho_bootmem[i].addr);
-- 
2.56.1


