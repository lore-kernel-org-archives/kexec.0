Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3FC0606A31D
	for <kexec@archiver.kernel.org>; Wed, 16 Dec 2026 06:04:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZV07Q6Ba;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=GuCCSH0a
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:In-Reply-To:
	From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rns+dvTayDJZ7st7Opy2aHaSyY3M5uXKgnM82X8Rlh4=; b=ZV07Q6Ba8brvCGvEQkruJXA52k
	gpRWp8j1JV8kgMtx5uMVlJ5urA3MLdLHOmLO1Vs4u1fybIMd9RU7Dov4/pcGPs/JHI8294UARojV2
	rOLItQxYNZQF1Qmxwu4KTPprktPlYkuX74ijHmedf0YkWDhKMG7ACsXadDG6ML7mTIG/z+ubbw95/
	OAv622Mi8M6K+2J5Iu3kBBWbVA/r9BWlN8EJ9p75anLMIYmEDCeBFWvGdRQT3ckZBsICN/wNe5cq5
	kfou1phsPygppVuXtMHrxFonhWSj1GCReZiuspt7G1+PhGE0mGrWdmaCiMMGqCTLt9hzixC4WQ8R+
	woaZW5Mw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdi8A-0000000CgKN-3nOa;
	Wed, 16 Dec 2026 06:04:50 +0000
Received: from mail-ed1-x530.google.com ([2a00:1450:4864:20::530])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdi87-0000000CgJx-2Lfd
	for kexec@lists.infradead.org;
	Wed, 16 Dec 2026 06:04:49 +0000
Received: by mail-ed1-x530.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so2542421a12.1
        for <kexec@lists.infradead.org>; Tue, 15 Dec 2026 22:04:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797401085; x=1798005885; darn=lists.infradead.org;
        h=content-type:in-reply-to:autocrypt:from:content-language:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rns+dvTayDJZ7st7Opy2aHaSyY3M5uXKgnM82X8Rlh4=;
        b=GuCCSH0a+Z/tr1chWI4ShUWtHnfl5thIV72x94k7nJiv4yyE87tAObbVZuphnRW4vi
         1uRlhHkL4dtEnH+GrwNcVvIVQp8q18yC6uAstEr162oELfjjClQicyMfKOIJATpap8wy
         AuVwDlZu2LCrEoX2Swv0kG2dkWpVFvXUmWt5Rf907neQ0YE4r1HLbtigidabwJjuhVQd
         38mbFMt7knPWn6r0asii1fNCeORTdFglHrfaGpfMsr5wG4bLUxmoJcsiVNBb4x/nA/Ia
         tAPj2A/C4CyJQisVd7yTZJIu3Fjhcf+Mx4qkaRVekn3UvYamETNLjoICI/r9rRQ1mFUy
         9gXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797401085; x=1798005885;
        h=content-type:in-reply-to:autocrypt:from:content-language:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rns+dvTayDJZ7st7Opy2aHaSyY3M5uXKgnM82X8Rlh4=;
        b=juKsG0DQ//w/f5S3k13a/1oo758gz/Balb+MEB6WwWzKUMRr25DAGoV6iKkW2v+rjL
         q1E+K10WSfliumDUcMhhYqQ4L35ePU3z/1SEOUaiepCYAczXSPfpZAoo1aNVpux5h3SY
         Og5+c961pdZLJBfKmcVe0YYOJdcp7SpQdGn3gT0ubybvMdFFlGYv0YiMHMD8U1J6afIQ
         uOFStVQGQMmB2164DrN28B2PKiFFdAEUyq+pXYhBXlsWs1qAEStlBtPRDuiWbjlHbM+5
         zvCQJdoS8G8dW2Z3putJhjYT/2ih70zh2uUar41dwsldm4ALGpmZNA/qR0SSwMZi+Srt
         29Bg==
X-Forwarded-Encrypted: i=1; AL+hErEccGhszEosEzT2wUWJizcQ6kjnYaRN72DhrZ0i1YB3QA5sCJhZWpq3WdOAjWFZMaumNlW6ng==@lists.infradead.org
X-Gm-Message-State: AB4q+uHqH99XUMCaAEpLxltzM1XbP/GkJyvMMCtrTUivf50DUtfc0xen
	NYmpWtAcdMEWGPqVYCh9GRAGidTD/rUeZq70gpsTUoRZypKU6Cw5evzzJMCcGx0v6YA=
X-Gm-Gg: AZFdTZdvwsCeM23MmaEmCAJFPt/PjPZnFo/gsNnETvW4mGXGGAXeK0YfkK6D4Ug2xgD
	TLZfPkQRHRYKGFsSwfYbiUfeOLUTKtgyvdLvyfdnGga38bUiI1nVlrhBHG+UWl2w2GsSjBrLMk2
	6J93iO9U0Q5Ix/JaIo4T6ld9Rt+zd7fWomP3yI6TzCQeScgc0GVFctl3rFUZSU0PDZIlYBOVy9D
	cs+MV7xDd3j/Q+DSCJVsbKxiWPodzEZEXK2x57NcqtIjZKvvZc7CYC63EWzX9WkY9sXjXmgCpCV
	Ep22YLX12AvLh0fvqUd18wriQ3Lj2bOw6B9qQQlgq2s0YH9O6KZM8tSIATs5HL1h37Fc/6IYW/K
	GJX5hfwj9vHjQj+lTsnALy7PjOQWF9CrGI9V6AgbScDfP0ZkGrtWHZ2N+B1/x1BFmlOY2V954HK
	9BgCXc7+HgO7ffiR6/kSQ6BDKA79CXavJxU68iTPSfgTZlBPc4krEGSp14dAqlmq2Oe2Np3zuNS
	YJFPAjH6hiONxgrZavanHnW2Cg8KjrxStU2M1LbPuO5gwURwfLhHnMgHEbIDYkXsktec90I1nOZ
	pQSpUSLjZny2vq45SrqGwugFmZ5kB2HskYe5dlQmH+CBJz60dtWUxQrSmDJui/RKFlSThbSqjIA
	JmxIlMSkzPQLXABfBlsWnwbDOOIESddgbYdz2EATbSxCyKQEtK9JvoccrOmOEKv/7edjwPYCQ
X-Received: by 2002:a05:6402:913:b0:6ba:be00:b9b2 with SMTP id 4fb4d7f45d1cf-6c9652dee8bmr720604a12.10.1797401084770;
        Tue, 15 Dec 2026 22:04:44 -0800 (PST)
Received: from ?IPV6:2a00:12d0:afa3:c01:92cc:e257:77ba:97a1? (2a00-12d0-afa3-c01-92cc-e257-77ba-97a1.ip.tng.de. [2a00:12d0:afa3:c01:92cc:e257:77ba:97a1])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8036260e9sm1460315a12.4.2026.12.15.22.04.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 22:04:44 -0800 (PST)
Message-ID: <eef3de2e-6bea-4a7b-9a15-e75928e98367@suse.com>
Date: Wed, 16 Dec 2026 07:04:43 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 4/8] x86/cacheinfo, mtrr: Skip stop_machine rendezvous
 in cache_ap_online() when MTRRs match
To: Saurabh Singh Sengar <ssengar@linux.microsoft.com>,
 Pasha Tatashin <pasha.tatashin@soleen.com>
Cc: kees@kernel.org, rppt@kernel.org, juri.lelli@redhat.com,
 nik.borisov@suse.com, tglx@kernel.org, vschneid@redhat.com,
 kprateek.nayak@amd.com, vincent.guittot@linaro.org, bp@alien8.de,
 jpoimboe@kernel.org, cgroups@vger.kernel.org, tony.luck@intel.com,
 david@kernel.org, mingo@redhat.com, akpm@linux-foundation.org,
 linux-mm@kvack.org, seanjc@google.com, ljs@kernel.org,
 zhangguopeng@kylinos.cn, dietmar.eggemann@arm.com, mhocko@suse.com,
 vinicius.gomes@intel.com, vbabka@kernel.org, linux-kernel@vger.kernel.org,
 peterz@infradead.org, surenb@google.com, hpa@zytor.com, x86@kernel.org,
 dmatlack@google.com, tim.c.chen@linux.intel.com, kexec@lists.infradead.org,
 pratyush@kernel.org, dave.hansen@linux.intel.com, rostedt@goodmis.org,
 gmonaco@redhat.com, mgorman@suse.de, graf@amazon.com,
 linux-edac@vger.kernel.org, liam@infradead.org, ridong.chen@linux.dev,
 blum@kernel.org, longman@redhat.com, bsegall@google.com,
 srivatsa@csail.mit.edu, jloeser@linux.microsoft.com
References: <20261019011446.834487-1-pasha.tatashin@soleen.com>
 <20261019011446.834487-5-pasha.tatashin@soleen.com>
 <ayGRUUBYSMetB4LM@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
Content-Language: en-US
From: =?UTF-8?B?SsO8cmdlbiBHcm/Dnw==?= <jgross@suse.com>
Autocrypt: addr=jgross@suse.com; keydata=
 xsBNBFOMcBYBCACgGjqjoGvbEouQZw/ToiBg9W98AlM2QHV+iNHsEs7kxWhKMjrioyspZKOB
 ycWxw3ie3j9uvg9EOB3aN4xiTv4qbnGiTr3oJhkB1gsb6ToJQZ8uxGq2kaV2KL9650I1SJve
 dYm8Of8Zd621lSmoKOwlNClALZNew72NjJLEzTalU1OdT7/i1TXkH09XSSI8mEQ/ouNcMvIJ
 NwQpd369y9bfIhWUiVXEK7MlRgUG6MvIj6Y3Am/BBLUVbDa4+gmzDC9ezlZkTZG2t14zWPvx
 XP3FAp2pkW0xqG7/377qptDmrk42GlSKN4z76ELnLxussxc7I2hx18NUcbP8+uty4bMxABEB
 AAHNH0p1ZXJnZW4gR3Jvc3MgPGpncm9zc0BzdXNlLmNvbT7CwHkEEwECACMFAlOMcK8CGwMH
 CwkIBwMCAQYVCAIJCgsEFgIDAQIeAQIXgAAKCRCw3p3WKL8TL8eZB/9G0juS/kDY9LhEXseh
 mE9U+iA1VsLhgDqVbsOtZ/S14LRFHczNd/Lqkn7souCSoyWsBs3/wO+OjPvxf7m+Ef+sMtr0
 G5lCWEWa9wa0IXx5HRPW/ScL+e4AVUbL7rurYMfwCzco+7TfjhMEOkC+va5gzi1KrErgNRHH
 kg3PhlnRY0Udyqx++UYkAsN4TQuEhNN32MvN0Np3WlBJOgKcuXpIElmMM5f1BBzJSKBkW0Jc
 Wy3h2Wy912vHKpPV/Xv7ZwVJ27v7KcuZcErtptDevAljxJtE7aJG6WiBzm+v9EswyWxwMCIO
 RoVBYuiocc51872tRGywc03xaQydB+9R7BHPzsBNBFOMcBYBCADLMfoA44MwGOB9YT1V4KCy
 vAfd7E0BTfaAurbG+Olacciz3yd09QOmejFZC6AnoykydyvTFLAWYcSCdISMr88COmmCbJzn
 sHAogjexXiif6ANUUlHpjxlHCCcELmZUzomNDnEOTxZFeWMTFF9Rf2k2F0Tl4E5kmsNGgtSa
 aMO0rNZoOEiD/7UfPP3dfh8JCQ1VtUUsQtT1sxos8Eb/HmriJhnaTZ7Hp3jtgTVkV0ybpgFg
 w6WMaRkrBh17mV0z2ajjmabB7SJxcouSkR0hcpNl4oM74d2/VqoW4BxxxOD1FcNCObCELfIS
 auZx+XT6s+CE7Qi/c44ibBMR7hyjdzWbABEBAAHCwF8EGAECAAkFAlOMcBYCGwwACgkQsN6d
 1ii/Ey9D+Af/WFr3q+bg/8v5tCknCtn92d5lyYTBNt7xgWzDZX8G6/pngzKyWfedArllp0Pn
 fgIXtMNV+3t8Li1Tg843EXkP7+2+CQ98MB8XvvPLYAfW8nNDV85TyVgWlldNcgdv7nn1Sq8g
 HwB2BHdIAkYce3hEoDQXt/mKlgEGsLpzJcnLKimtPXQQy9TxUaLBe9PInPd+Ohix0XOlY+Uk
 QFEx50Ki3rSDl2Zt2tnkNYKUCvTJq7jvOlaPd6d/W0tZqpyy7KVay+K4aMobDsodB3dvEAs6
 ScCnh03dDAFgIq5nsB11j3KPKdVoPlfucX2c7kGNH+LUMbzqV6beIENfNexkOfxHfw==
In-Reply-To: <ayGRUUBYSMetB4LM@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------3YQDzyr6e1M498LR8heM5hiZ"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_220447_651452_4043F3A9 
X-CRM114-Status: GOOD (  13.34  )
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------3YQDzyr6e1M498LR8heM5hiZ
Content-Type: multipart/mixed; boundary="------------AxTQDDI3UTwQIFMCZdEx4OIP";
 protected-headers="v1"; hp="clear"
Message-ID: <eef3de2e-6bea-4a7b-9a15-e75928e98367@suse.com>
Date: Wed, 16 Dec 2026 07:04:43 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 4/8] x86/cacheinfo, mtrr: Skip stop_machine rendezvous
 in cache_ap_online() when MTRRs match
To: Saurabh Singh Sengar <ssengar@linux.microsoft.com>,
 Pasha Tatashin <pasha.tatashin@soleen.com>
Cc: kees@kernel.org, rppt@kernel.org, juri.lelli@redhat.com,
 nik.borisov@suse.com, tglx@kernel.org, vschneid@redhat.com,
 kprateek.nayak@amd.com, vincent.guittot@linaro.org, bp@alien8.de,
 jpoimboe@kernel.org, cgroups@vger.kernel.org, tony.luck@intel.com,
 david@kernel.org, mingo@redhat.com, akpm@linux-foundation.org,
 linux-mm@kvack.org, seanjc@google.com, ljs@kernel.org,
 zhangguopeng@kylinos.cn, dietmar.eggemann@arm.com, mhocko@suse.com,
 vinicius.gomes@intel.com, vbabka@kernel.org, linux-kernel@vger.kernel.org,
 peterz@infradead.org, surenb@google.com, hpa@zytor.com, x86@kernel.org,
 dmatlack@google.com, tim.c.chen@linux.intel.com, kexec@lists.infradead.org,
 pratyush@kernel.org, dave.hansen@linux.intel.com, rostedt@goodmis.org,
 gmonaco@redhat.com, mgorman@suse.de, graf@amazon.com,
 linux-edac@vger.kernel.org, liam@infradead.org, ridong.chen@linux.dev,
 blum@kernel.org, longman@redhat.com, bsegall@google.com,
 srivatsa@csail.mit.edu, jloeser@linux.microsoft.com
References: <20261019011446.834487-1-pasha.tatashin@soleen.com>
 <20261019011446.834487-5-pasha.tatashin@soleen.com>
 <ayGRUUBYSMetB4LM@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
Content-Language: en-US
From: =?UTF-8?B?SsO8cmdlbiBHcm/Dnw==?= <jgross@suse.com>
Autocrypt: addr=jgross@suse.com; keydata=
 xsBNBFOMcBYBCACgGjqjoGvbEouQZw/ToiBg9W98AlM2QHV+iNHsEs7kxWhKMjrioyspZKOB
 ycWxw3ie3j9uvg9EOB3aN4xiTv4qbnGiTr3oJhkB1gsb6ToJQZ8uxGq2kaV2KL9650I1SJve
 dYm8Of8Zd621lSmoKOwlNClALZNew72NjJLEzTalU1OdT7/i1TXkH09XSSI8mEQ/ouNcMvIJ
 NwQpd369y9bfIhWUiVXEK7MlRgUG6MvIj6Y3Am/BBLUVbDa4+gmzDC9ezlZkTZG2t14zWPvx
 XP3FAp2pkW0xqG7/377qptDmrk42GlSKN4z76ELnLxussxc7I2hx18NUcbP8+uty4bMxABEB
 AAHNH0p1ZXJnZW4gR3Jvc3MgPGpncm9zc0BzdXNlLmNvbT7CwHkEEwECACMFAlOMcK8CGwMH
 CwkIBwMCAQYVCAIJCgsEFgIDAQIeAQIXgAAKCRCw3p3WKL8TL8eZB/9G0juS/kDY9LhEXseh
 mE9U+iA1VsLhgDqVbsOtZ/S14LRFHczNd/Lqkn7souCSoyWsBs3/wO+OjPvxf7m+Ef+sMtr0
 G5lCWEWa9wa0IXx5HRPW/ScL+e4AVUbL7rurYMfwCzco+7TfjhMEOkC+va5gzi1KrErgNRHH
 kg3PhlnRY0Udyqx++UYkAsN4TQuEhNN32MvN0Np3WlBJOgKcuXpIElmMM5f1BBzJSKBkW0Jc
 Wy3h2Wy912vHKpPV/Xv7ZwVJ27v7KcuZcErtptDevAljxJtE7aJG6WiBzm+v9EswyWxwMCIO
 RoVBYuiocc51872tRGywc03xaQydB+9R7BHPzsBNBFOMcBYBCADLMfoA44MwGOB9YT1V4KCy
 vAfd7E0BTfaAurbG+Olacciz3yd09QOmejFZC6AnoykydyvTFLAWYcSCdISMr88COmmCbJzn
 sHAogjexXiif6ANUUlHpjxlHCCcELmZUzomNDnEOTxZFeWMTFF9Rf2k2F0Tl4E5kmsNGgtSa
 aMO0rNZoOEiD/7UfPP3dfh8JCQ1VtUUsQtT1sxos8Eb/HmriJhnaTZ7Hp3jtgTVkV0ybpgFg
 w6WMaRkrBh17mV0z2ajjmabB7SJxcouSkR0hcpNl4oM74d2/VqoW4BxxxOD1FcNCObCELfIS
 auZx+XT6s+CE7Qi/c44ibBMR7hyjdzWbABEBAAHCwF8EGAECAAkFAlOMcBYCGwwACgkQsN6d
 1ii/Ey9D+Af/WFr3q+bg/8v5tCknCtn92d5lyYTBNt7xgWzDZX8G6/pngzKyWfedArllp0Pn
 fgIXtMNV+3t8Li1Tg843EXkP7+2+CQ98MB8XvvPLYAfW8nNDV85TyVgWlldNcgdv7nn1Sq8g
 HwB2BHdIAkYce3hEoDQXt/mKlgEGsLpzJcnLKimtPXQQy9TxUaLBe9PInPd+Ohix0XOlY+Uk
 QFEx50Ki3rSDl2Zt2tnkNYKUCvTJq7jvOlaPd6d/W0tZqpyy7KVay+K4aMobDsodB3dvEAs6
 ScCnh03dDAFgIq5nsB11j3KPKdVoPlfucX2c7kGNH+LUMbzqV6beIENfNexkOfxHfw==
In-Reply-To: <ayGRUUBYSMetB4LM@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>

--------------AxTQDDI3UTwQIFMCZdEx4OIP
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

T24gMTUuMTIuMjYgMjA6MTMsIFNhdXJhYmggU2luZ2ggU2VuZ2FyIHdyb3RlOg0KPiBPbiBT
dW4sIE9jdCAxOCwgMjAyNiBhdCAwOToxNDo0MlBNIC0wNDAwLCBQYXNoYSBUYXRhc2hpbiB3
cm90ZToNCj4+IER1cmluZyBpbml0aWFsIGJvb3QgKGNhY2hlX2Fwc19pbml0KCkpIGFuZCBh
Y3Jvc3Mgd2FybSBDUFUgb2ZmbGluZS9vbmxpbmUNCj4+IGN5Y2xlcywgdGhlIEFQJ3MgaGFy
ZHdhcmUgTVRSUiBNU1JzIGhhdmUgYWxyZWFkeSBiZWVuIHByb2dyYW1tZWQgdG8gbWF0Y2gN
Cj4+IHRoZSBzYXZlZCBtdHJyX3N0YXRlLiBTdG9wcGluZyBhbGwgb25saW5lIENQVXMgaW4g
c3RvcF9tYWNoaW5lIChhbmQNCj4+IGZsdXNoaW5nIGNhY2hlcyBvbiB0aGUgQVApIHdoZW4g
dGhlIEFQJ3MgTVRSUnMgYWxyZWFkeSBtYXRjaCBtdHJyX3N0YXRlDQo+PiBpcyB1bm5lY2Vz
c2FyeS4NCj4gDQo+IFRoZSBzYW1lIGNoZWNrIGNhbiBoZWxwIGF0IGJvb3QgYXMgd2VsbC4g
T25jZSBhbGwgdGhlIENQVXMgYXJlIHVwLA0KPiBjYWNoZV9hcHNfaW5pdCgpIHN0b3BzIHRo
ZW0gYWxsIHdpdGggc3RvcF9tYWNoaW5lKCksIGFuZCBlYWNoIENQVSBzZXRzDQo+IHVwIGl0
cyBNVFJScyBhbmQgUEFUIGFnYWluIGluIGNhY2hlX2NwdV9pbml0KCkuIFRoYXQgdGFrZXMN
Cj4gY2FjaGVfZGlzYWJsZV9sb2NrLCBzbyB0aGUgQ1BVcyBkbyBpdCBvbmUgYXQgYSB0aW1l
LCBhbmQgZWFjaCBvbmUgbWF5DQo+IGZsdXNoIGl0cyBjYWNoZXMgd2hpbGUgdGhlIG90aGVy
cyB3YWl0LiBXaXRoIDY0MCB2Q1BVcyB0aGF0IGFkZHMgdXAgdG8NCj4gYWJvdXQgNTAgbXMu
DQpJJ2QgcmF0aGVyIGdvIHdpdGggbXkgc2VyaWVzIFsxXSBmb3IgdGhhdCBjYXNlLg0KDQoN
Ckp1ZXJnZW4NCg0KWzFdOiBodHRwczovL2xvcmUua2VybmVsLm9yZy9sa21sLzIwMjYwMTMw
MTEzNjI1LjU5OTMwNS0xLWpncm9zc0BzdXNlLmNvbS8NCg==

--------------AxTQDDI3UTwQIFMCZdEx4OIP--

--------------3YQDzyr6e1M498LR8heM5hiZ
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsB5BAABCAAjFiEEhRJncuj2BJSl0Jf3sN6d1ii/Ey8FAmsiKfsFAwAAAAAACgkQsN6d1ii/Ey/A
qAf8CNoqCqcP6hYPwf6D71kk6alFEZRFDlUcVqDB65RXRbKoGiIKA+tSjqzlPfHglnHiO83TM0+s
iaDQGl+aqk3lJlg6tlq8fLZ4S8cYcSR3afdvcDwR//8aZGBYSbhGuJfRoAJ2BCDah4IwZeQtbQMp
AIWFE7xbqyBAlAqyxSvyROlfGKOzdbPQX5Kj0mEQMdJTR5RV0vfqlD2oKiAtisGeFu46swiJwzP5
RmUbT2lwrRpHi7alLBtYXCAvZjFrhOc4dpWlf59f23AqhPGnSAh4Vx8FoiAUWKH8yy0OW+a8uon7
a1qe8PBCVDExkP6hu1JTZqVPenapzywjO2RwDCDOZA==
=wNYV
-----END PGP SIGNATURE-----

--------------3YQDzyr6e1M498LR8heM5hiZ--

