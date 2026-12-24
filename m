Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06877606A31A
	for <kexec@archiver.kernel.org>; Thu, 24 Dec 2026 21:42:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ATlwNxoP;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ClGWyM39
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:In-Reply-To:Subject:CC:To:From:Date:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:References:List-Unsubscribe-Post:
	List-Owner; bh=0a38kuBrHrAvMZLmCu9xy7gOq1kjyIQdww/FMDZwxPs=; b=ATlwNxoPOj8DdB
	xLcBBuLJvCxwEzBY0eB4CBclKgf5POjp8G0SuI4Kj9aQH33UXI1Ccc/GDWrO7SJIjzc6isaVz4k7O
	HokjxynHTogTLuVwPyK8Ao4RQowyq8ru+J6p+laucvOlErj6px3cJfCc2iiQVR3VbceAWsE1M/VKn
	xsVT/htJcj9fV8EBZvLIs2Cp/2opOAcqX3GBHfhw5Uj/xaxJwAG6sT7TNHJAwgEWb9gaM4wjbP6D4
	/ZjWauqqijj7oWGvH4btWjWOU5nmDEffCWyhHymDZyjr5YAmYrmlbqsbNIf1tgUu28PybmAkDMYp1
	RM3MyD7UliasEcBAtZew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgqa6-0000000FjX4-4066;
	Thu, 24 Dec 2026 21:42:38 +0000
Received: from out-32.mta0.migadu.com ([2001:41d0:1004:224b::20])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgqa0-0000000FjWf-4C6K
	for kexec@lists.infradead.org;
	Thu, 24 Dec 2026 21:42:34 +0000
X-Envelope-To: kexec@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=kzhVVmZNNWVXRhPCtnkLauLyeoQY0EoZDOZsDhc5TQk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798148548; v=1; x=1798753348;
 b=ClGWyM39z4HUvc0HnMYnz9xzwhA++fcF/ToPNNcM2wx8AklzBTcRIqJg/O7tGJrE+djUJXh8
 1D0upZ7sQf3K/E4fVFSuh0csSjIKxON7hoc+lfVov//fl7GQor+nzRBjDOf7HIw5AEZb6mY+gU8
 T/rTuXoUDRErow5AdlnSsFhQ=
X-Envelope-To: kexec@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id c72bd90badfd6c27;
	Thu, 24 Dec 2026 21:42:28 +0000
X-Mizu-Trace-ID: c72bd90badfd6c27
X-Migadu-Flow: FLOW_OUT
Date: Thu, 24 Dec 2026 21:42:24 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: sinha.aryan03@gmail.com
CC: akpm@linux-foundation.org, arnd@arndb.de, baoquan.he@linux.dev,
 kexec@lists.infradead.org, linux-kernel@vger.kernel.org, pratyush@kernel.org,
 rppt@kernel.org, tatashin@kernel.org
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH=5D_kexec=3A_Return_-EFAULT_when_c?=
 =?US-ASCII?Q?ompat_kexec=5Fload=28=29_fails_to_copy_segments?=
In-Reply-To: <20261224151636.33871-1-sinha.aryan03@gmail.com>
Message-ID: <5D64D2DA-6AF7-4F4B-B306-F96BDAD90057@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_134233_570562_806A5073 
X-CRM114-Status: UNSURE (   8.93  )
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 24 December 2026 15:15:42 GMT, Aryan Sinha <sinha.aryan03@gmail.com>
wrote:
>copy_from_user() function returns the number of bytes it cannot copy.
> The compat syscall passes that value back to the userspace, so a bad
> segments
>pointer gives a positive return value and it looks like success.
>
>To fix this, we return -EFAULT like the code did before it was reworked,
>and like the
>native syscall does.
>
>Fixes: 5d700a0fd71d ("kexec: avoid compat_alloc_user_space")

Looks sane,

Reviewed-by: Bradley Morgan <bradley.morgan@linux.dev>


>Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>
>---
> kernel/kexec.c | 5 +++--
> 1 file changed, 3 insertions(+), 2 deletions(-)
>
>diff --git a/kernel/kexec.c b/kernel/kexec.c
>index 90756dc63..614af1ec9 100644
>--- a/kernel/kexec.c
>+++ b/kernel/kexec.c
>@@ -289,9 +289,10 @@ COMPAT_SYSCALL_DEFINE4(kexec_load, compat_ulong_t, entry,
> 		return -ENOMEM;
> 
> 	for (i = 0; i < nr_segments; i++) {
>-		result = copy_from_user(&in, &segments[i], sizeof(in));
>-		if (result)
>+		if (copy_from_user(&in, &segments[i], sizeof(in))) {
>+			result = -EFAULT;
> 			goto fail;
>+		}
> 
> 		ksegments[i].buf   = compat_ptr(in.buf);
> 		ksegments[i].bufsz = in.bufsz;
>
>base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
>

--- Thanks!

