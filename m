Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0327606A31C
	for <kexec@archiver.kernel.org>; Sun, 29 Nov 2026 05:02:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ObN+Q4Rf;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=iRONEuGX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:Cc
	:To:Subject:From:References:In-Reply-To:Message-ID:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DJw89Rfnixrp9PF2ps5+PfuwZCEhwutee71X/Jvp99s=; b=ObN+Q4RfzVcLtHuFAxp/PzKGnS
	pp/89E1HF8PT5leg7DbM4mOGtZ2oub13CaQZNYpoH4y1M0OkTsojCzorhAC2zu8DDkCZsZf92OA4m
	YXKCaZNep8OIpRdNrWFC+oPFEqriq2NObgjeEPb09DjBwhNB4Eb8ir4GDEhgIPz0BCU52a8fVZrlM
	oliz/EfN7+mjfkTlhUaPXB2GlCHK27lYMwrBtXa25ZPTglwv8suIgF1grxG9Ai/ZEG6PE6bU+Tx8X
	KkGRHi5XgWEvvN/gFtip8IQITFbwrjNVjv0FSn+ETbDhsT/pxwgeOKat6VJFcY1hdyXAUP/iHNwMn
	Az0u0GYA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXX35-00000001aRg-1WqL;
	Sun, 29 Nov 2026 05:02:03 +0000
Received: from mail-yx1-xb12d.google.com ([2607:f8b0:4864:20::b12d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXX2y-00000001aPd-2mwi
	for kexec@lists.infradead.org;
	Sun, 29 Nov 2026 05:02:02 +0000
Received: by mail-yx1-xb12d.google.com with SMTP id 956f58d0204a3-67db23d8892so9822509d50.2
        for <kexec@lists.infradead.org>; Sat, 28 Nov 2026 21:01:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795928515; x=1796533315; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DJw89Rfnixrp9PF2ps5+PfuwZCEhwutee71X/Jvp99s=;
        b=iRONEuGXk67AY3VisyeN762gDXpfyBIxLhhkCRrFu1PZ6N1AZEP6pQr3HCayU+O3mI
         9vkhjF7DCwAMDswErEtcHtEKPhcSlBjADRsfyjhA6ugWvlguJ5vI8Vl6MxShF6IvYfx7
         eZ5admvawkVAafYn18DTa3x0dRLbjvJEnuXeA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795928515; x=1796533315;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DJw89Rfnixrp9PF2ps5+PfuwZCEhwutee71X/Jvp99s=;
        b=sWH+y94oWceHZkUAASb/mfKTVQ+MDlUNvrn06buAuo44Ahw6RTG9G8h8IV2jgZE6Mi
         GIPhu8FXg+6xm0GmQ2LqEsiUqEqAwhfqSA6JxFbbBtlTuR0vOZ+IzGixETzjCqtqt0WQ
         7tJLccWtOryvvPqY6m75lPOw8ulgcH2vCWVolukun7CgOifCPM/OLtxjBq7xiFrEocMo
         IS8YcqKVN3cly8mHqNKw+vr8BFlwODP8vvLVbBSZ7mUz3TXPCaeQO4/2NuoCHkN4cOWY
         zXdp6ENIADBKIv+nRJEDBbc6gD6az2Gxs8IGFaRvrgw+jss97ZhbB5nssd+4nd/MemL2
         4png==
X-Forwarded-Encrypted: i=1; AL+hErFNE7EhX0dTG2fFoyFmzGnNxDVlP71LrZSTBLpOxP324Ulyj74RpHJuCcnk5M81jkvEgk3SZw==@lists.infradead.org
X-Gm-Message-State: APuU4Z8RVczrTObLLfhXjijd4E4amIoX/nWBPGJDaO87i0iAH3N37jCu
	5jvwkUU/mHCmNBCR8+k9/dpCY9eocDk/1GKePqmsWSXDcb87MPFvUSSQdyN8PB/dSSM=
X-Gm-Gg: AZFdTZc28RHxkLoFeRPDvsDumfy4HncJdplTVyz7t7NS71dvHgI6VZU+gZ3C7vTxrqQ
	9WtREOlFt6gd9RLhCf75fLLFFKBvNR3OH+iZcxpu+ruYyMY5kj62YGfs33PpEBrTxkBW6VBsek8
	6V5D+quHKATU1DOe2Ik2UAfV0WcOVVHtQwBLjjm6F4bONeyw6eOZjg8NbK8QejlodjjRtOPTspR
	89S4Jzp0U1JTfxcXcCjEUNP73VRA1tngobX8TP/uXlKWhKSyYkcb6Oy75/rYbXSAS9yIRTttObR
	zPzSwilcdfw5Hogg19723uWpkaEAFNGdEg5jEUo2pr+Ltv6UJclGgmkkzyok3DMjvWsS9DbkbPu
	1rYyg7HWRbuWF0e6kY81kuk2aZiT4NSLUOftggkn1ps3wRyxdMZPw2GdAgBuCXgD/BHi/MMc7nM
	ue+dZWLc4qAjynlV+501tKzW0c9cof8PZlOKNGDpMEH2qJm/35GnB2sEax3djX8OOX04TTD29jv
	SX858DhX+8vbhW3qGPfBBp+C8jIqYnNMK7VhNkxfijPwYLd3lza2sYHhEiQKbbTu53X1dOzNHFd
	WW4utUkVGo7llZlJMlXKFVVNYY04omHxiUGvU/BlkwF20D9gt/BlRkgSONNiaCL6cP3Vnf6vYel
	gX5DQKAe2e4dl0iei0n+iI8EpfF9Sfdrt8eXuZWRkoGGD0X8IHVDc7IJhb6EWPTykS5czbZg0kn
	uQKnjQQ6CCILsQkBkud1J8DnzDJKssnakjSIxsBwKHxp+M96cqjqO9ZgC95Okn6cnc9yphbO+4J
	DUs2SSFSp+i+U0sdraNZX4=
X-Received: by 2002:a53:c7c7:0:b0:67d:bcde:a159 with SMTP id 956f58d0204a3-67df44922b1mr10609143d50.90.1795928515510;
        Sat, 28 Nov 2026 21:01:55 -0800 (PST)
Received: from [172.20.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df33e01e1sm13397445d50.23.2026.11.28.21.01.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 21:01:54 -0800 (PST)
Date: Sat, 28 Nov 2026 21:01:51 -0800
Message-ID: <87b6c744e6413d49872df0ccbc8798c409df51b6.1795928397.git.chris@chrisdown.name>
In-Reply-To: <cover.1795928397.git.chris@chrisdown.name>
References: <cover.1795928397.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 2/2] kho: count bootmem in CmaTotal
To: Mike Rapoport <rppt@kernel.org>,
    Pasha Tatashin <pasha.tatashin@soleen.com>,
    Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>,
    kexec@lists.infradead.org,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    David Hildenbrand <david@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_210156_729357_98520F9D 
X-CRM114-Status: UNSURE (   9.72  )
X-CRM114-Notice: Please train this message.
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

/proc/meminfo shows totalcma_pages as CmaTotal, but cma_new_area(),
cma_drop_area() and cma_activate_area() only update it for their own
areas. As such, bootmem is never in CmaTotal. Bootmem pageblocks are
MIGRATE_CMA though, so their free pages are in CmaFree, and without any
other CMA areas CmaFree ends up larger than CmaTotal. For example, with
4 GiB over two nodes and kho_bootmem=32M,512M,256M, which is 1056 MiB of
bootmem:

                 cold boot   after KHO kexec
    CmaTotal          0 kB              0 kB
    CmaFree     1071076 kB         988188 kB

Let's add bootmem to totalcma_pages wherever kho_init() adds it to
zone->cma_pages, that is, after init_cma_reserved_pageblock() on a cold
boot, and in kho_account_incoming_bootmem() on a KHO boot. With this
applied, CmaTotal has bootmem accounted correctly after both boots.
This happens long after mem_init_print_info(), so the "Memory:" boot
line doesn't change.

Fixes: 3dc92c311498 ("kexec: add Kexec HandOver (KHO) generation helpers")
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/liveupdate/kexec_handover.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/liveupdate/kexec_handover.c b/kernel/liveupdate/kexec_handover.c
index 7cc87338df24..8efef4a37991 100644
--- a/kernel/liveupdate/kexec_handover.c
+++ b/kernel/liveupdate/kexec_handover.c
@@ -1886,6 +1886,7 @@ static void __init kho_account_incoming_bootmem(void)
 				continue;
 
 			page_zone(page)->cma_pages += pageblock_nr_pages;
+			totalcma_pages += pageblock_nr_pages;
 		}
 	}
 }
@@ -1950,6 +1951,7 @@ static __init int kho_init(void)
 		for (pfn = base_pfn; pfn < base_pfn + count;
 		     pfn += pageblock_nr_pages)
 			init_cma_reserved_pageblock(pfn_to_page(pfn));
+		totalcma_pages += count;
 	}
 
 	WARN_ON_ONCE(kho_debugfs_blob_add(&kho_out.dbg, "fdt",
-- 
2.56.1


