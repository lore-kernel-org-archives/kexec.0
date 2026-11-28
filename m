Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88E1D606A33E
	for <kexec@archiver.kernel.org>; Sat, 28 Nov 2026 18:27:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L0bbYWCe;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=TbeCOVdS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:Cc
	:To:Subject:From:References:In-Reply-To:Message-ID:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pH+IIUxEHtaoxheYVASImFgJqG0OeXX/M3zAE0ZQvac=; b=L0bbYWCer1cw9i5x1maIP2H/2t
	e2x0EFDTgs5GoFleMwyAU8E6kD/C4qmfKoUPnlZoDmNlfsiu/6/+SHOJmYQNHm7yR7aaEWSkyjVvR
	ckdOemNNKMNC0RoHNdM4Qoren4kl4YAJDkP2HFwG6HBVgid0os1IcyjPUB2JnUnnU40mHzvU23763
	FjYjr9x64bmcMnD1oGSd4hca0sXKhKXI8QrwC/SKkUAu9qvuypJhgp+r8gTSrqHAFAlUtIXHrY0ln
	jSpJ6u5A8m4U+3AvlFgMPdQkbAtsVWkKYCWEQWmv8ZcSLWYVBIrbW1jAjElWG10qcQ0ULbFEmcxvG
	vjaCrfyA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXN9A-000000015vz-0xxw;
	Sat, 28 Nov 2026 18:27:40 +0000
Received: from mail-yx1-xb135.google.com ([2607:f8b0:4864:20::b135])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXN95-000000015uK-0lCt
	for kexec@lists.infradead.org;
	Sat, 28 Nov 2026 18:27:36 +0000
Received: by mail-yx1-xb135.google.com with SMTP id 956f58d0204a3-67c0bd676eeso6298922d50.3
        for <kexec@lists.infradead.org>; Sat, 28 Nov 2026 10:27:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795890454; x=1796495254; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pH+IIUxEHtaoxheYVASImFgJqG0OeXX/M3zAE0ZQvac=;
        b=TbeCOVdSZFc0uPWSCwDqVgVzQL7E2Ry6Y8dr9bKHjg57erBWOnNhyimHAg09+893fj
         VcupK6seU2Ku2gE7UcLaAFjn9vOIfPmNM2OXZ6pK8etBg+ia3A82Zcpu+zUwxMaOH1T+
         WFF1wSOk4Z56F4a4mLeNpGInlKawNvhz6hbDY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795890454; x=1796495254;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pH+IIUxEHtaoxheYVASImFgJqG0OeXX/M3zAE0ZQvac=;
        b=RbqlCVuz3O//+e245ZINCsTqZcPUC9gSzbhBKS8Jqhf+af91C/gCkrnBNXTZDXjhZ0
         jnz3TrehK1qHkAULpWWn7R0MAEaB4bADn3dhQ6vtTBIELE3vKpy+AAvzcYoAg/3DC25t
         FhorqhAqcyHDuFR4p2WNinNui92qFuL78DkPsQexE+LABI5SuP/RmEE27J1ZKmGE7yfq
         WUWxAGqdy0462eWw28TPNIhreBe511RkIFYu+lsNLU1Dl/qJdMU9O00ucz6T63PPrJsw
         Lql/TvehSyoJJRxZ4/5v3H01Lo/ib642F/ihCNjvP47/G7nMUk6dtZjNe3MjchVJhZxX
         +slw==
X-Forwarded-Encrypted: i=1; AL+hErHILaiwWcVYy+gXZIu1N+OZKW4Z9X2TNYJI7wP6kjCPwC63bmhURdEjyFL5+2ZXM08Pj9ZfNQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z/R490ltcuqpAtwZlaWxmYM2/PfMnTdkPmUgajT9iatmukAIjbu
	k7NtItUSEmpSIx5SxJL9jZC13p2a+vNMGtLvHCwfh/nunXDc5Tcb1oic3tZ130YmWJA=
X-Gm-Gg: AZFdTZfmsupNEDvMs14Oaj5jR/l6UYH4KlJbxkc35YIGBXHkcW5vT2lABEDRvzzCbMS
	2yYTlyZEvp/jNENoWLz3sXNqYd0TfQGu3RbClHfoSfWybuY07wzoOiVeh38dX26fSGqQkRVHBTt
	AT/PatUMMMaOqGx3XlfCEzgnXxqO0f8tqjb7D0HUs65QphGOyYRQypqlpd2Rc/n+/0jNWgrKGBU
	OMgSwOrGlh+hynePontB90DwuMrpB5iianCNAsc4gtAKroczWt3wFTqVc8TXMlfI78gOvFpNeZ8
	ioyI7TFS/lEYizZgz6lsTRO0mTh8szZShNvY9Km3CEH+qZTB8je62VhV2UtkYdo9MrYe8KJB9DE
	BR4M6LIRk6+y9y/hLV1eDD8sU8cMIzfwV7D7RsDPSJ4RQA9FbJILl2WduhkO9bfEHyISQ4h92kS
	JzrB9OjFkFTI0WswBu5WzI/bBkY88Nnipwisj3m+oqwr+8+1GshWtjbBX8/WNGua0tnJ4EL8PxS
	nin0q9AfqgKqJNl+DUbZY4Cs3S+4hkA0nlSXov8FN1Rbgg9h/pvomZr0HB5nIOVjDkEwlLfuP4a
	3dNQLITfU9wdQaOpQ4mH49TC+RCeeoaNyKIeeSkNU2xh6pzIcymh/JXoTmTGWP8m1rUuCOyjmCG
	1xnjyPJDi92ylacmdpryfxYCYjNoAaf1fEBK8Rfhi/wWaaittW+pEyXrEqOH1VKZfzsVwM9dE4G
	4VULLdE5BDTMijxkUCBpNw8ezjmLmLpNpjLJzwpVcVvOI9Zo+qVwKQFT+ltjgHWEdocFw4Oc173
	cTmHvVJxYWChrOBENanCto=
X-Received: by 2002:a05:690e:d4a:b0:677:bf19:f062 with SMTP id 956f58d0204a3-67df4455068mr11255646d50.71.1795890453916;
        Sat, 28 Nov 2026 10:27:33 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df30e4407sm13153091d50.0.2026.11.28.10.27.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 10:27:33 -0800 (PST)
Date: Sat, 28 Nov 2026 10:27:32 -0800
Message-ID: <4015fa169046f1ac59bf3d8b0218a2c2e6c7ed22.1795857773.git.chris@chrisdown.name>
In-Reply-To: <cover.1795857773.git.chris@chrisdown.name>
References: <cover.1795857773.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 1/7] kho: Reclaim the metadata page left reserved after
 kexec
To: Pasha Tatashin <pasha.tatashin@soleen.com>,
    Mike Rapoport <rppt@kernel.org>,
    Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>,
    Baoquan He <baoquan.he@linux.dev>,
    Jonathan Corbet <corbet@lwn.net>,
    Shuah Khan <skhan@linuxfoundation.org>,
    kexec@lists.infradead.org,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    linux-doc@vger.kernel.org,
    linux-kselftest@vger.kernel.org,
    kernel-team@meta.com,
    Breno Leitao <leitao@debian.org>,
    sashiko-bot@kernel.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_102735_225155_667E114A 
X-CRM114-Status: UNSURE (   9.94  )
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

After a KHO kexec, the new kernel keeps the page holding the previous
kernel's kexec metadata reserved for as long as it runs. It only needs
the page once, since kho_in_kexec_metadata() copies the previous release
and the kexec count out of it at boot, and nothing reads it again.

Free it with kho_restore_free() once copying is complete.

Tested-by: Breno Leitao <leitao@debian.org>
Reviewed-by: Pasha Tatashin <pasha.tatashin@soleen.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/liveupdate/kexec_handover.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/liveupdate/kexec_handover.c b/kernel/liveupdate/kexec_handover.c
index 38e65d210cb9..233c126f6352 100644
--- a/kernel/liveupdate/kexec_handover.c
+++ b/kernel/liveupdate/kexec_handover.c
@@ -1814,6 +1814,8 @@ static void __init kho_in_kexec_metadata(void)
 
 	pr_info("exec from: %s (count %u)\n",
 		kho_in.previous_release, kho_in.kexec_count);
+
+	kho_restore_free(metadata);
 }
 
 /*
-- 
2.56.1


